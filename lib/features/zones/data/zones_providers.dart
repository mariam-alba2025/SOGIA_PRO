 // lib/features/zones/data/zones_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/auto_policy.dart';
import '../../../core/domain/device_state.dart';
import '../../../core/domain/manual_override.dart';
import '../../../core/storage/daos/alerts_dao.dart';
import '../../../core/storage/daos/telemetry_dao.dart';
import '../../../core/storage/daos/zones_dao.dart';
import '../../../core/storage/database.dart' as db;
import '../../../core/storage/database_provider.dart';
import '../../../shared/demo/demo_farm_data.dart';
import '../../../shared/demo/demo_telemetry_data.dart';
import '../../../shared/demo/demo_zone_data.dart';

final zonesSummaryProvider =
FutureProvider<List<DemoZoneSummary>>((ref) async {
final database = await ref.watch(appDatabaseProvider.future);
final rows = await ZonesDao(database).getAllZones();
return rows.map(_mapZoneToSummary).toList();
});

final zoneDetailProvider =
FutureProvider.family<DemoZoneDetail?, String>((ref, zoneId) async {
final database = await ref.watch(appDatabaseProvider.future);
final row = await ZonesDao(database).getZoneById(zoneId);
if (row == null) return null;

final allAlerts = await AlertsDao(database).getAllAlerts();
final zoneAlerts = allAlerts.where((a) => a.zoneId == zoneId).toList();
final lastAlert =
zoneAlerts.isEmpty ? null : _mapToAlertPreview(zoneAlerts.first);

return _mapZoneToDetail(row, lastAlert);
});

final telemetrySeriesProvider =
FutureProvider.family<DemoTimeSeries, String>((ref, zoneId) async {
final database = await ref.watch(appDatabaseProvider.future);
final dao = TelemetryDao(database);
final now = DateTime.now().toUtc();

final last24 = await dao.getPoints(
zoneId: zoneId,
sensorType: 'soil_moisture',
from: now.subtract(const Duration(hours: 24)),
to: now,
);

final last7d = await dao.getPoints(
zoneId: zoneId,
sensorType: 'soil_moisture',
from: now.subtract(const Duration(days: 7)),
to: now,
);

final h24 = <DemoChartPoint>[];
for (final r in last24) {
if (r.value == null) continue;
h24.add(DemoChartPoint(ts: r.timestamp.toUtc(), value: r.value!));
}

final byDay = <String, List<double>>{};
for (final r in last7d) {
if (r.value == null) continue;
final ts = r.timestamp.toUtc();
final key = '${ts.year.toString().padLeft(4, '0')}-'
'${ts.month.toString().padLeft(2, '0')}-'
'${ts.day.toString().padLeft(2, '0')}';
byDay.putIfAbsent(key, () => []).add(r.value!);
}
final d7 = <DemoChartPoint>[];
for (final entry in byDay.entries) {
final parts = entry.key.split('-').map(int.parse).toList();
final ts = DateTime.utc(parts[0], parts[1], parts[2], 12);
final avg = entry.value.reduce((a, b) => a + b) / entry.value.length;
d7.add(DemoChartPoint(ts: ts, value: avg));
}
d7.sort((a, b) => a.ts.compareTo(b.ts));

return DemoTimeSeries(moisture24h: h24, moisture7d: d7);
});

DemoZoneSummary _mapZoneToSummary(db.Zone row) {
return DemoZoneSummary(
id: row.id,
displayName: row.displayName,
moisture: row.lastMoisture,
ec: row.lastEc,
hasWarning: !row.isHealthy,
statusLabel: row.isHealthy ? 'نشط' : 'تنبيه',
);
}

DemoZoneDetail _mapZoneToDetail(db.Zone row, DemoAlertPreview? lastAlert) {
final diff = DateTime.now().difference(row.lastReadingAt);
final lastReadingAtStr = diff.inSeconds < 60
? 'قبل ${diff.inSeconds} ثانية'
    : diff.inMinutes < 60
? 'قبل ${diff.inMinutes} دقيقة'
    : 'قبل ${diff.inHours} ساعة';

return DemoZoneDetail(
id: row.id,
displayName: row.displayName,
isHealthy: row.isHealthy,
moisture: row.lastMoisture,
ec: row.lastEc,
ecStatus: row.ecStatus,
flowStatus: 'طبيعي',
 flowPresent: true,
pumpState: _pumpStateToArabic(row.pumpState),
valveState: row.valveNote,
moistureStart: row.moistureStart,
moistureStop: row.moistureStop,
lastReadingAt: lastReadingAtStr,
lastAlert: lastAlert,
isPumpRunning: row.pumpState == PumpState.running,
isManualRunning: row.manualOverride == ManualOverride.running,
isSuspendedByUser: row.autoPolicy == AutoPolicy.suspendedByUser,
);
}

String _pumpStateToArabic(PumpState s) {
switch (s) {
case PumpState.running:
return 'تعمل الآن';
case PumpState.stopped:
return 'متوقفة تلقائياً';
case PumpState.unknown:
return 'غير معروفة';
}
}

DemoAlertPreview _mapToAlertPreview(db.Alert alert) {
return DemoAlertPreview(
title: alert.title,
subtitle: alert.description,
isCritical: alert.severity == 'critical',
);
}