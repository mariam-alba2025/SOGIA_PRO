// test/unit/alert_service_notification_test.dart
import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/notifications/notification_event.dart';
import 'package:pro_sogia/core/notifications/notification_service.dart';
import 'package:pro_sogia/core/storage/database.dart' hide Alert;
import 'package:pro_sogia/features/alerts/data/alert_service.dart';
import 'package:pro_sogia/features/alerts/domain/alert.dart';

class _FakeNotificationService implements NotificationService {
  final List<NotificationEvent> received = [];
  final StreamController<NotificationEvent> _ctrl =
  StreamController<NotificationEvent>.broadcast();

  @override
  Stream<NotificationEvent> get events => _ctrl.stream;

  @override
  void show(NotificationEvent event) {
    received.add(event);
    if (!_ctrl.isClosed) _ctrl.add(event);
  }

  @override
  void dispose() {
    if (!_ctrl.isClosed) _ctrl.close();
  }
}

Alert _sample({
  String id = 'a1',
  String code = 'low_moisture',
  String? zoneId = 'zone_1',
  AlertSeverity severity = AlertSeverity.critical,
}) {
  final t = DateTime.utc(2026, 12, 25, 10, 0);
  return Alert(
    id: id,
    code: code,
    severity: severity,
    zoneId: zoneId,
    title: 'جفاف',
    description: 'moisture 20%',
    cause: '20%',
    suggestedAction: 'irrigate',
    createdAt: t,
    lastSeenAt: t,
  );
}

void main() {
  late AppDatabase db;
  late _FakeNotificationService notifications;
  late AlertService service;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    notifications = _FakeNotificationService();
    service = AlertService(db, notifications: notifications);
  });

  tearDown(() async {
    await db.close();
    notifications.dispose();
  });

  group('AlertService — notification hooks', () {
    test('new alert → notification fired with correct severity', () async {
      await service.report(_sample(severity: AlertSeverity.critical));

      expect(notifications.received.length, 1);
      expect(notifications.received.first.severity,
          NotificationSeverity.critical);
      expect(notifications.received.first.alertId, 'a1');
      expect(notifications.received.first.title, 'جفاف');
    });

    test('dedupe repeat → no notification', () async {
      await service.report(_sample());
      await service.report(_sample(
        id: 'a2',
        code: 'low_moisture',
        zoneId: 'zone_1',
      ));

      expect(notifications.received.length, 1);
    });

    test('warning severity mapped correctly', () async {
      await service.report(_sample(severity: AlertSeverity.warning));
      expect(notifications.received.first.severity,
          NotificationSeverity.warning);
    });

    test('info severity mapped correctly', () async {
      await service.report(_sample(severity: AlertSeverity.info));
      expect(notifications.received.first.severity, NotificationSeverity.info);
    });

    test('no notification service → no crash', () async {
      final service2 = AlertService(db);
      await service2.report(_sample(id: 'a-no-notif'));
      final alerts = await db.select(db.alerts).get();
      expect(alerts.any((a) => a.id == 'a-no-notif'), isTrue);
    });

    test('different code+zone → two notifications', () async {
      await service.report(_sample(code: 'code_1', zoneId: 'zone_1'));
      await service.report(_sample(
        id: 'a2',
        code: 'code_2',
        zoneId: 'zone_1',
      ));

      expect(notifications.received.length, 2);
    });
  });
}