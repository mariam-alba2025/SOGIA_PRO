// test/unit/live_client_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/network/live/live_client.dart';
import 'package:pro_sogia/core/network/live/live_message.dart';
import 'package:pro_sogia/core/network/live/mock_live_client.dart';

MockLiveClient _newClient() {
  return MockLiveClient()
    ..connectionDelay = Duration.zero
    ..reconnectDelay = const Duration(milliseconds: 50);
}

Future<void> _flush() => Future<void>.delayed(Duration.zero);

void main() {
  late MockLiveClient client;

  setUp(() {
    client = _newClient();
  });

  tearDown(() {
    client.dispose();
  });

  group('connect / disconnect', () {
    test('starts disconnected', () {
      expect(client.currentState, LiveConnectionState.disconnected);
    });

    test('connect → transitions to connected', () async {
      final states = <LiveConnectionState>[];
      client.stateChanges.listen(states.add);

      await client.connect();
      await _flush();

      expect(client.currentState, LiveConnectionState.connected);
      expect(
        states,
        containsAllInOrder([
          LiveConnectionState.connecting,
          LiveConnectionState.connected,
        ]),
      );
    });

    test('connect is idempotent when already connected', () async {
      await client.connect();
      await client.connect();
      expect(client.currentState, LiveConnectionState.connected);
    });

    test('disconnect → disconnected', () async {
      await client.connect();
      await client.disconnect();
      expect(client.currentState, LiveConnectionState.disconnected);
    });
  });

  group('offline / online simulation', () {
    test('simulateOffline → reconnecting', () async {
      await client.connect();
      client.simulateOffline();
      expect(client.currentState, LiveConnectionState.reconnecting);
    });

    test('simulateOnline from reconnecting → connected', () async {
      await client.connect();
      client.simulateOffline();
      expect(client.currentState, LiveConnectionState.reconnecting);
      client.simulateOnline();
      expect(client.currentState, LiveConnectionState.connected);
    });

    test('simulateOffline while disconnected does nothing', () {
      client.simulateOffline();
      expect(client.currentState, LiveConnectionState.disconnected);
    });
  });

  group('message emission', () {
    test('emit when connected → delivered', () async {
      await client.connect();
      final received = <LiveMessage>[];
      client.messages.listen(received.add);

      client.emit(LiveMessage(
        type: LiveEventType.telemetry,
        messageId: 'm1',
        timestamp: DateTime.utc(2026, 12, 25),
        payload: {'zone_id': 'zone_1'},
      ));
      await _flush();

      expect(received.length, 1);
      expect(received.first.messageId, 'm1');
    });

    test('emit when disconnected → dropped', () async {
      final received = <LiveMessage>[];
      client.messages.listen(received.add);

      client.emit(LiveMessage(
        type: LiveEventType.telemetry,
        messageId: 'm1',
        timestamp: DateTime.utc(2026, 12, 25),
        payload: {},
      ));
      await _flush();

      expect(received, isEmpty);
    });

    test('emit when reconnecting → dropped', () async {
      await client.connect();
      client.simulateOffline();

      final received = <LiveMessage>[];
      client.messages.listen(received.add);

      client.emit(LiveMessage(
        type: LiveEventType.telemetry,
        messageId: 'm1',
        timestamp: DateTime.utc(2026, 12, 25),
        payload: {},
      ));
      await _flush();

      expect(received, isEmpty);
    });
  });

  group('dispose', () {
    test('closes streams safely', () async {
      await client.connect();
      client.dispose();
      // No exception on subsequent emit
      client.emit(LiveMessage(
        type: LiveEventType.telemetry,
        messageId: 'm1',
        timestamp: DateTime.utc(2026, 12, 25),
        payload: {},
      ));
    });
  });
}