// test/unit/connection_state_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/network/connection_state.dart';

void main() {
  ConnectionSnapshot snap({
    bool server = false,
    bool device = false,
    bool local = false,
    bool reconnecting = false,
    DateTime? lastReading,
  }) =>
      ConnectionSnapshot(
        serverReachable: server,
        deviceReachable: device,
        localDeviceReachable: local,
        reconnecting: reconnecting,
        lastReadingAt: lastReading,
      );

  group('ConnectionSnapshot.status derivation', () {
    test('server + device → connected', () {
      expect(snap(server: true, device: true).status,
          ConnectionStatus.connected);
    });

    test('server only → deviceOffline', () {
      expect(snap(server: true).status, ConnectionStatus.deviceOffline);
    });

    test('local only → localOnly', () {
      expect(snap(local: true).status, ConnectionStatus.localOnly);
    });

    test('nothing → disconnected', () {
      expect(snap().status, ConnectionStatus.disconnected);
    });

    test('reconnecting overrides all', () {
      expect(
        snap(server: true, device: true, reconnecting: true).status,
        ConnectionStatus.reconnecting,
      );
    });
  });

  group('ConnectionSnapshot.initial', () {
    test('demo default = local only', () {
      const s = ConnectionSnapshot.initial();
      expect(s.status, ConnectionStatus.localOnly);
    });
  });

  group('isReadingFresh', () {
    test('null → false', () {
      expect(snap(local: true).isReadingFresh, isFalse);
    });

    test('5s ago → true', () {
      expect(
        snap(
          local: true,
          lastReading: DateTime.now().toUtc().subtract(const Duration(seconds: 5)),
        ).isReadingFresh,
        isTrue,
      );
    });

    test('60s ago → false', () {
      expect(
        snap(
          local: true,
          lastReading:
          DateTime.now().toUtc().subtract(const Duration(seconds: 60)),
        ).isReadingFresh,
        isFalse,
      );
    });
  });

  group('copyWith', () {
    test('updates a single field', () {
      const s = ConnectionSnapshot.initial();
      final updated = s.copyWith(serverReachable: true);
      expect(updated.serverReachable, isTrue);
      expect(updated.localDeviceReachable, isTrue); // preserved
    });

    test('clearLastReadingAt resets the timestamp', () {
      final s = ConnectionSnapshot.initial()
          .copyWith(lastReadingAt: DateTime.now().toUtc());
      expect(s.lastReadingAt, isNotNull);
      final cleared = s.copyWith(clearLastReadingAt: true);
      expect(cleared.lastReadingAt, isNull);
    });
  });
}