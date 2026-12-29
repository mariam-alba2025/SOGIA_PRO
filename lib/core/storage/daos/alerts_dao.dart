// lib/core/storage/daos/alerts_dao.dart
import 'package:drift/drift.dart';

import '../database.dart';

part 'alerts_dao.g.dart';

@DriftAccessor(tables: [Alerts])
class AlertsDao extends DatabaseAccessor<AppDatabase> with _$AlertsDaoMixin {
  AlertsDao(super.db);

  Future<List<Alert>> getAllAlerts() =>
      (select(alerts)..orderBy([(t) => OrderingTerm.desc(t.lastSeenAt)]))
          .get();

  Stream<List<Alert>> watchAllAlerts() =>
      (select(alerts)..orderBy([(t) => OrderingTerm.desc(t.lastSeenAt)]))
          .watch();

  Future<void> upsertAlert(AlertsCompanion alert) =>
      into(alerts).insertOnConflictUpdate(alert);

  Future<void> upsertAllAlerts(List<AlertsCompanion> list) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(alerts, list);
    });
  }

  /// يبحث عن تنبيه نشط (غير محلول) بنفس code + zoneId.
  ///
  /// إذا zoneId == null → يبحث عن تنبيهات عامة (بدون منطقة).
  Future<Alert?> findActiveByCodeAndZone({
    required String code,
    String? zoneId,
  }) {
    final query = select(alerts)
      ..where((t) =>
      t.code.equals(code) & t.resolveStatus.equals('unresolved'));
    if (zoneId == null) {
      query.where((t) => t.zoneId.isNull());
    } else {
      query.where((t) => t.zoneId.equals(zoneId));
    }
    return query.getSingleOrNull();
  }

  /// يزيد repeatCount ويُحدّث lastSeenAt + description + cause.
  Future<void> bumpRepeat({
    required String id,
    required DateTime lastSeenAt,
    required String description,
    String? cause,
  }) async {
    final current =
    await (select(alerts)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (current == null) return;
    await (update(alerts)..where((t) => t.id.equals(id))).write(
      AlertsCompanion(
        repeatCount: Value(current.repeatCount + 1),
        lastSeenAt: Value(lastSeenAt),
        description: Value(description),
        cause: Value(cause),
      ),
    );
  }

  /// يُعلّم التنبيه كـ «تمت مراجعته» (لا يعني الحل).
  Future<void> markReviewed(String id) {
    return (update(alerts)..where((t) => t.id.equals(id)))
        .write(const AlertsCompanion(reviewStatus: Value('reviewed')));
  }

  /// يُعلّم التنبيه كـ «تم حله».
  Future<void> markResolved(String id) {
    return (update(alerts)..where((t) => t.id.equals(id)))
        .write(const AlertsCompanion(resolveStatus: Value('resolved')));
  }
}