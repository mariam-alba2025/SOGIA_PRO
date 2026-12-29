// lib/features/alerts/data/alert_service.dart
import 'package:drift/drift.dart';

import '../../../core/notifications/notification_event.dart';
import '../../../core/notifications/notification_service.dart';
import '../../../core/storage/daos/alerts_dao.dart';
import '../../../core/storage/database.dart' hide Alert;
import '../domain/alert.dart';

/// خدمة التنبيهات — منطق الدمج + إطلاق الإشعارات.
class AlertService {
  final AppDatabase _db;
  final NotificationService? _notifications;

  AlertService(this._db, {NotificationService? notifications})
      : _notifications = notifications;

  /// يبلّغ عن تنبيه.
  ///
  /// - تنبيه نشط بنفس (code, zoneId) → دمج (لا إشعار).
  /// - تنبيه جديد → إنشاء + إشعار.
  Future<Alert> report(Alert incoming) async {
    final dao = AlertsDao(_db);
    final existing = await dao.findActiveByCodeAndZone(
      code: incoming.code,
      zoneId: incoming.zoneId,
    );

    if (existing != null) {
      await dao.bumpRepeat(
        id: existing.id,
        lastSeenAt: incoming.lastSeenAt,
        description: incoming.description,
        cause: incoming.cause,
      );
      // incoming.copyWith → domain.Alert (لا existing.copyWith الذي يُرجع Drift.Alert)
      return incoming.copyWith(
        id: existing.id,
        repeatCount: existing.repeatCount + 1,
      );
    }

    await dao.upsertAlert(_toCompanion(incoming));

    _notifications?.show(NotificationEvent(
      title: incoming.title,
      body: incoming.description,
      severity: _mapSeverity(incoming.severity),
      alertId: incoming.id,
      timestamp: DateTime.now().toUtc(),
    ));

    return incoming;
  }

  Future<void> markReviewed(String id) => AlertsDao(_db).markReviewed(id);

  Future<void> markResolved(String id) => AlertsDao(_db).markResolved(id);

  NotificationSeverity _mapSeverity(AlertSeverity s) => switch (s) {
    AlertSeverity.critical => NotificationSeverity.critical,
    AlertSeverity.warning => NotificationSeverity.warning,
    AlertSeverity.info => NotificationSeverity.info,
  };

  AlertsCompanion _toCompanion(Alert a) {
    return AlertsCompanion(
      id: Value<String>(a.id),
      code: Value<String>(a.code),
      severity: Value<String>(a.severity.name),
      zoneId: Value<String?>(a.zoneId),
      title: Value<String>(a.title),
      description: Value<String>(a.description),
      cause: Value<String?>(a.cause),
      suggestedAction: Value<String>(a.suggestedAction),
      createdAt: Value<DateTime>(a.createdAt),
      lastSeenAt: Value<DateTime>(a.lastSeenAt),
      repeatCount: Value<int>(a.repeatCount),
      reviewStatus: Value<String>(a.reviewStatus.name),
      resolveStatus: Value<String>(a.resolveStatus.name),
    );
  }
}