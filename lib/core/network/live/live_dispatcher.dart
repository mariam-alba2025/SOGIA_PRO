// lib/core/network/live/live_dispatcher.dart
import 'package:drift/drift.dart' show Value;

import '../../../features/alerts/data/alert_service.dart';
import '../../../features/alerts/domain/alert.dart';
import '../../domain/command_status.dart';
import '../../notifications/notification_service.dart';
import '../../storage/daos/commands_dao.dart';
import '../../storage/daos/zones_dao.dart';
import '../../storage/database.dart' hide Alert;
import '../../storage/ingestion_service.dart';
import 'live_message.dart';

class LiveDispatcher {
final AppDatabase _db;
final NotificationService? _notifications;

LiveDispatcher(this._db, {NotificationService? notifications})
    : _notifications = notifications;

Future<void> dispatch(LiveMessage msg) async {
switch (msg.type) {
case LiveEventType.telemetry:
await _handleTelemetry(msg.payload, msg.timestamp);
break;
case LiveEventType.commandStatus:
await _handleCommandStatus(msg.payload, msg.timestamp);
break;
case LiveEventType.alertUpdated:
await _handleAlertUpdated(msg.payload);
break;
case LiveEventType.deviceStatus:
await _handleDeviceStatus(msg.payload);
break;
}
}

Future<void> _handleTelemetry(
Map<String, dynamic> payload,
DateTime fallbackTs,
) async {
final zoneId = payload['zone_id'] as String?;
if (zoneId == null) return;

final tsStr = payload['ts'] as String?;
final ts = tsStr != null ? DateTime.parse(tsStr).toUtc() : fallbackTs;

final readings = (payload['readings'] as List?) ?? const [];
if (readings.isEmpty) return;

final ingestion = IngestionService(_db);
for (final raw in readings) {
if (raw is! Map) continue;
final m = raw.cast<String, dynamic>();
final sensorType = m['sensor_type'] as String?;
if (sensorType == null) continue;
await ingestion.ingest(IncomingReading(
zoneId: zoneId,
sensorType: sensorType,
value: (m['value'] as num?)?.toDouble(),
unit: m['unit'] as String? ?? '',
quality: m['quality'] as String? ?? 'ok',
timestampUtc: ts,
));
}
}

Future<void> _handleCommandStatus(
Map<String, dynamic> payload,
DateTime fallbackTs,
) async {
final id = payload['command_id'] as String?;
final statusName = payload['status'] as String?;
if (id == null || statusName == null) return;

final CommandStatus status;
try {
status = CommandStatus.values.byName(statusName);
} catch (_) {
return;
}

final ackedStr = payload['acked_at'] as String?;
DateTime? ackedAt;
if (ackedStr != null) {
ackedAt = DateTime.parse(ackedStr).toUtc();
} else if (status == CommandStatus.executed ||
status == CommandStatus.accepted ||
status == CommandStatus.rejected ||
status == CommandStatus.failed) {
ackedAt = fallbackTs;
}

await CommandsDao(_db).updateStatus(
id,
status,
reason: payload['reason'] as String?,
ackedAt: ackedAt,
);
}

Future<void> _handleAlertUpdated(Map<String, dynamic> payload) async {
final id = payload['id'] as String?;
final code = payload['code'] as String?;
final severityName = payload['severity'] as String?;
final title = payload['title'] as String?;
final description = payload['description'] as String?;
final createdAtStr = payload['created_at'] as String?;
final lastSeenStr = payload['last_seen_at'] as String?;

if (id == null ||
code == null ||
severityName == null ||
title == null ||
description == null ||
createdAtStr == null ||
lastSeenStr == null) {
return;
}

final AlertSeverity severity;
final AlertReviewStatus review;
final AlertResolveStatus resolve;
try {
severity = AlertSeverity.values.byName(severityName);
review = AlertReviewStatus.values
    .byName(payload['review_status'] as String? ?? 'notReviewed');
resolve = AlertResolveStatus.values
    .byName(payload['resolve_status'] as String? ?? 'unresolved');
} catch (_) {
return;
}

final alert = Alert(
id: id,
code: code,
severity: severity,
zoneId: payload['zone_id'] as String?,
title: title,
description: description,
cause: payload['cause'] as String?,
suggestedAction: payload['suggested_action'] as String? ?? '',
createdAt: DateTime.parse(createdAtStr).toUtc(),
lastSeenAt: DateTime.parse(lastSeenStr).toUtc(),
repeatCount: (payload['repeat_count'] as num?)?.toInt() ?? 1,
reviewStatus: review,
resolveStatus: resolve,
);

await AlertService(_db, notifications: _notifications).report(alert);
}

Future<void> _handleDeviceStatus(Map<String, dynamic> payload) async {
if (payload['emergency'] is String) {
await _setMeta('emergency', payload['emergency'] as String);
}
if (payload['tank_blocked'] is bool) {
await _setMeta(
'tankBlocked',
(payload['tank_blocked'] as bool) ? 'true' : 'false',
);
}

final zones = (payload['zones'] as List?) ?? const [];
if (zones.isEmpty) return;

final zonesDao = ZonesDao(_db);
for (final raw in zones) {
if (raw is! Map) continue;
final m = raw.cast<String, dynamic>();
final zoneId = m['zone_id'] as String?;
if (zoneId == null) continue;

if (m['moisture_start'] is int && m['moisture_stop'] is int) {
await zonesDao.updateThresholds(
zoneId,
start: m['moisture_start'] as int,
stop: m['moisture_stop'] as int,
);
}
}
}

Future<void> _setMeta(String key, String value) async {
await _db.into(_db.appMeta).insertOnConflictUpdate(
AppMetaCompanion(key: Value(key), value: Value(value)),
);
}
}