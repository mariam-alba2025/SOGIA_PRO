// lib/features/alerts/data/alerts_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/daos/alerts_dao.dart';
import '../../../core/storage/database.dart' as db;
import '../../../core/storage/database_provider.dart';
import '../domain/alert.dart';
import 'alert_service.dart';

/// قائمة التنبيهات من Drift.
///
/// FutureProvider — للتحديث بعد أي mutation استخدم ref.invalidate.
/// (StreamProvider كان يترك Timer معلّقاً في widget tests.)
final alertsListProvider = FutureProvider<List<Alert>>((ref) async {
  final database = await ref.watch(appDatabaseProvider.future);
  final rows = await AlertsDao(database).getAllAlerts();
  return rows.map(_mapRow).toList();
});

/// خدمة التنبيهات (dedup + review + resolve).
///
/// ملاحظة: غير مستخدمة في الـ UI بعد (6.2).
final alertServiceProvider = Provider<AlertService>((ref) {
  final dbAsync = ref.watch(appDatabaseProvider);
  return dbAsync.when(
    data: (database) => AlertService(database),
    loading: () => throw StateError('قاعدة البيانات لم تُهيَّأ بعد'),
    error: (e, _) => throw StateError('فشل تحميل قاعدة البيانات: $e'),
  );
});

Alert _mapRow(db.Alert row) {
  return Alert(
    id: row.id,
    code: row.code,
    severity: AlertSeverity.values.byName(row.severity),
    zoneId: row.zoneId,
    title: row.title,
    description: row.description,
    cause: row.cause,
    suggestedAction: row.suggestedAction,
    createdAt: row.createdAt,
    lastSeenAt: row.lastSeenAt,
    repeatCount: row.repeatCount,
    reviewStatus: AlertReviewStatus.values.byName(row.reviewStatus),
    resolveStatus: AlertResolveStatus.values.byName(row.resolveStatus),
  );
}