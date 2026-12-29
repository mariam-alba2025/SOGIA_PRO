// test/unit/live_bridge_test.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/network/connection_manager.dart';
import 'package:pro_sogia/core/network/connection_state.dart';
import 'package:pro_sogia/core/network/live/live_message.dart';
import 'package:pro_sogia/core/network/live/live_providers.dart';
import 'package:pro_sogia/core/network/live/mock_live_client.dart';

MockLiveClient _makeClient() => MockLiveClient()
  ..connectionDelay = Duration.zero
  ..reconnectDelay = const Duration(milliseconds: 50);

Future<void> _flush([int ms = 100]) async {
  await Future<void>.delayed(Duration(milliseconds: ms));
}

void main() {
  group('LiveBridge — state propagation', () {
    test('connected → server + device reachable', () async {
      final client = _makeClient();
      final container = ProviderContainer(overrides: [
        liveClientProvider.overrideWithValue(client),
      ]);
      addTearDown(() {
        container.dispose();
        client.dispose();
      });

      final bridge = container.read(liveBridgeProvider);
      bridge.start();
      await _flush();

      final snap = container.read(connectionManagerProvider);
      expect(snap.serverReachable, isTrue);
      expect(snap.deviceReachable, isTrue);
      expect(snap.reconnecting, isFalse);
      expect(snap.status, ConnectionStatus.connected);
    });

    test('simulateOffline → reconnecting', () async {
      final client = _makeClient();
      final container = ProviderContainer(overrides: [
        liveClientProvider.overrideWithValue(client),
      ]);
      addTearDown(() {
        container.dispose();
        client.dispose();
      });

      final bridge = container.read(liveBridgeProvider);
      bridge.start();
      await _flush();

      client.simulateOffline();
      await _flush();

      final snap = container.read(connectionManagerProvider);
      expect(snap.reconnecting, isTrue);
      expect(snap.status, ConnectionStatus.reconnecting);
    });

    test('simulateOnline → connected again', () async {
      final client = _makeClient();
      final container = ProviderContainer(overrides: [
        liveClientProvider.overrideWithValue(client),
      ]);
      addTearDown(() {
        container.dispose();
        client.dispose();
      });

      final bridge = container.read(liveBridgeProvider);
      bridge.start();
      await _flush();
      client.simulateOffline();
      await _flush();
      client.simulateOnline();
      await _flush();

      final snap = container.read(connectionManagerProvider);
      expect(snap.status, ConnectionStatus.connected);
    });
  });

  group('LiveBridge — message marking', () {
    test('markReadingAt updates ConnectionManager', () async {
      final client = _makeClient();
      final container = ProviderContainer(overrides: [
        liveClientProvider.overrideWithValue(client),
      ]);
      addTearDown(() {
        container.dispose();
        client.dispose();
      });

      final bridge = container.read(liveBridgeProvider);
      bridge.start();
      await _flush();

      final ts = DateTime.utc(2026, 12, 25, 10, 0);
      client.emit(LiveMessage(
        type: LiveEventType.telemetry,
        messageId: 'm1',
        timestamp: ts,
        payload: {'zone_id': 'zone_1', 'readings': []},
      ));
      await _flush(200);

      final snap = container.read(connectionManagerProvider);
      expect(snap.lastReadingAt, isNotNull);
      expect(snap.lastReadingAt!.isAtSameMomentAs(ts), isTrue);
    });
  });
}