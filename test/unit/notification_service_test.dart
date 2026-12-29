// test/unit/notification_service_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/notifications/notification_event.dart';
import 'package:pro_sogia/core/notifications/notification_service.dart';

NotificationEvent _ev(NotificationSeverity s, {String title = 'T'}) =>
    NotificationEvent(
      title: title,
      body: 'body',
      severity: s,
      timestamp: DateTime.utc(2026, 12, 25),
    );

void main() {
  // Required: GlobalKey.currentState needs WidgetsFlutterBinding initialized.
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DevNotificationService — stream', () {
    test('emits event when allowed', () async {
      final key = GlobalKey<ScaffoldMessengerState>();
      final svc = DevNotificationService(key, (_) => true);
      addTearDown(svc.dispose);

      final received = <NotificationEvent>[];
      svc.events.listen(received.add);

      svc.show(_ev(NotificationSeverity.critical));
      await Future<void>.delayed(Duration.zero);

      expect(received.length, 1);
      expect(received.first.severity, NotificationSeverity.critical);
    });

    test('drops event when not allowed', () async {
      final key = GlobalKey<ScaffoldMessengerState>();
      final svc = DevNotificationService(
        key,
            (s) => s != NotificationSeverity.info,
      );
      addTearDown(svc.dispose);

      final received = <NotificationEvent>[];
      svc.events.listen(received.add);

      svc.show(_ev(NotificationSeverity.info));
      svc.show(_ev(NotificationSeverity.critical));
      await Future<void>.delayed(Duration.zero);

      expect(received.length, 1);
      expect(received.first.severity, NotificationSeverity.critical);
    });

    test('multiple events broadcast to multiple listeners', () async {
      final key = GlobalKey<ScaffoldMessengerState>();
      final svc = DevNotificationService(key, (_) => true);
      addTearDown(svc.dispose);

      final a = <NotificationEvent>[];
      final b = <NotificationEvent>[];
      svc.events.listen(a.add);
      svc.events.listen(b.add);

      svc.show(_ev(NotificationSeverity.warning));
      await Future<void>.delayed(Duration.zero);

      expect(a.length, 1);
      expect(b.length, 1);
    });

    test('no-op after dispose (no exception)', () async {
      final key = GlobalKey<ScaffoldMessengerState>();
      final svc = DevNotificationService(key, (_) => true);
      svc.dispose();
      // Should not throw.
      svc.show(_ev(NotificationSeverity.critical));
    });
  });
}