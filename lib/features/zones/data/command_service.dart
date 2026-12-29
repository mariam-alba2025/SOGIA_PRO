// lib/features/zones/data/command_service.dart
import 'dart:convert';

import 'package:drift/drift.dart' show Value;

import '../../../core/domain/auto_policy.dart';
import '../../../core/domain/command_status.dart';
import '../../../core/domain/device_state.dart';
import '../../../core/domain/manual_override.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/result.dart';
import '../../../core/storage/daos/commands_dao.dart';
import '../../../core/storage/daos/zones_dao.dart';
import '../../../core/storage/database.dart' as db;
import '../domain/command.dart';

/// خدمة إرسال أوامر التحكم.
///
/// مسارَان:
/// - api != null → POST /controls/commands + poll GET حتى ACK
/// - api == null → محاكاة محلية (Demo / اختبارات وحدة)
class CommandService {
final db.AppDatabase _db;
final ApiClient? _api;

CommandService(this._db, {ApiClient? api}) : _api = api;

Future<Result<Command>> send(Command cmd) async {
final commandsDao = CommandsDao(_db);

// ── Idempotency ────────────────────────────────────
final existing = await commandsDao.getById(cmd.id);
if (existing != null) {
if (existing.type != cmd.type.wireName) {
return const Err(ValidationFailure('معرّف أمر مكرر لنوع مختلف'));
}
if (existing.zoneId != cmd.zoneId) {
return const Err(ValidationFailure('معرّف أمر مكرر لمنطقة مختلفة'));
}
if (existing.payloadJson != cmd.payloadJson) {
return const Err(ValidationFailure('معرّف أمر مكرر بمعطيات مختلفة'));
}
final existingStatus = existing.status;
if (existingStatus == CommandStatus.executed) {
return Ok(_mapRow(existing));
}
if (existingStatus == CommandStatus.sent ||
existingStatus == CommandStatus.accepted) {
return const Err(ValidationFailure('الأمر قيد التنفيذ — انتظر التأكيد'));
}
return const Err(ValidationFailure('معرّف أمر مكرر — استخدم أمراً جديداً'));
}

// ── Expiry ─────────────────────────────────────────
if (cmd.expiresAt.isBefore(DateTime.now().toUtc())) {
return const Err(ValidationFailure('انتهت صلاحية الأمر قبل الإرسال'));
}

// ── Payload validation ─────────────────────────────
final payloadErr = _validatePayload(cmd);
if (payloadErr != null) return Err(ValidationFailure(payloadErr));

// ── Insert as sent ─────────────────────────────────
await commandsDao.insert(_toCompanion(cmd));

// ── Safety checks (محلية — قبل أي شبكة) ────────────
final safetyErr = await _localSafetyCheck(cmd);
if (safetyErr != null) {
await commandsDao.updateStatus(
cmd.id,
CommandStatus.rejected,
reason: safetyErr,
ackedAt: DateTime.now().toUtc(),
);
return Ok(_mapRow((await commandsDao.getById(cmd.id))!));
}

// ── Network path ───────────────────────────────────
if (_api != null) {
return _executeViaNetwork(cmd, commandsDao);
}

// ── Local simulation (offline / tests) ─────────────
await commandsDao.updateStatus(cmd.id, CommandStatus.accepted);
await _applyEffectsForType(cmd);
await commandsDao.updateStatus(
cmd.id,
CommandStatus.executed,
ackedAt: DateTime.now().toUtc(),
);
return Ok(_mapRow((await commandsDao.getById(cmd.id))!));
}

Future<Result<Command>> _executeViaNetwork(
Command cmd,
CommandsDao dao,
) async {
final postResult = await _api!.post(
ApiEndpoints.controlsCommands,
body: {
'command_id': cmd.id,
'type': cmd.type.wireName,
'zone_id': cmd.zoneId,
'payload': _parsePayloadOrEmpty(cmd.payloadJson),
'created_at': cmd.createdAt.toIso8601String(),
'expires_at': cmd.expiresAt.toIso8601String(),
},
);
if (postResult is Err) {
 await dao.updateStatus(
  cmd.id,
  CommandStatus.failed,
  reason: postResult.failure.message,
 );
 return Err(postResult.failure);
}

// Poll GET until final status or timeout.
final finalStatus = await _pollStatus(cmd);
await dao.updateStatus(
cmd.id,
finalStatus,
ackedAt: finalStatus == CommandStatus.expired
? null
    : DateTime.now().toUtc(),
);

if (finalStatus == CommandStatus.executed) {
await _applyEffectsForType(cmd);
}

return Ok(_mapRow((await dao.getById(cmd.id))!));
}

Future<CommandStatus> _pollStatus(Command cmd) async {
final deadline = DateTime.now().add(const Duration(seconds: 3));
while (DateTime.now().isBefore(deadline)) {
final getResult = await _api!.get(ApiEndpoints.commandById(cmd.id));
if (getResult is Ok) {
final data = getResult.value;
if (data is Map) {
final statusName = data['status'] as String?;
if (statusName != null) {
try {
final status = CommandStatus.values.byName(statusName);
if (status != CommandStatus.sent &&
status != CommandStatus.accepted) {
return status;
}
} catch (_) {}
}
}
}
await Future<void>.delayed(const Duration(milliseconds: 100));
}
return CommandStatus.expired;
}

Future<String?> _localSafetyCheck(Command cmd) async {
final emergency = await _getMeta('emergency');
final tankBlocked = await _getMeta('tankBlocked');

if (cmd.type == CommandType.startIrrigation) {
if (emergency == 'active') {
return 'الطوارئ نشطة — يجب استئناف النظام أولاً';
}
if (tankBlocked == 'true') {
return 'مستوى الخزان منخفض — التشغيل ممنوع';
}
}
if ((cmd.type == CommandType.resumeAuto ||
cmd.type == CommandType.emergencyResume) &&
tankBlocked == 'true') {
return 'مستوى الخزان منخفض — الاستئناف ممنوع';
}
return null;
}

Future<void> _applyEffectsForType(Command cmd) async {
final zonesDao = ZonesDao(_db);
switch (cmd.type) {
case CommandType.startIrrigation:
await zonesDao.updateManualState(
cmd.zoneId!,
manualOverride: ManualOverride.running,
autoPolicy: AutoPolicy.suspendedByManual,
pumpState: PumpState.running,
valveState: ValveState.open,
);
break;
case CommandType.stopIrrigation:
await zonesDao.updateManualState(
cmd.zoneId!,
manualOverride: ManualOverride.stoppedByUser,
autoPolicy: AutoPolicy.suspendedByUser,
pumpState: PumpState.stopped,
valveState: ValveState.closed,
);
break;
case CommandType.resumeAuto:
await zonesDao.updateManualState(
cmd.zoneId!,
manualOverride: ManualOverride.none,
autoPolicy: AutoPolicy.active,
);
break;
case CommandType.setMoistureThresholds:
final payload = jsonDecode(cmd.payloadJson) as Map<String, dynamic>;
await zonesDao.updateThresholds(
cmd.zoneId!,
start: payload['start'] as int,
stop: payload['stop'] as int,
);
break;
case CommandType.emergencyStop:
await _setMeta('emergency', 'active');
final allZones = await zonesDao.getAllZones();
for (final z in allZones) {
await zonesDao.updateManualState(
z.id,
manualOverride: ManualOverride.stoppedByUser,
autoPolicy: AutoPolicy.suspendedByUser,
pumpState: PumpState.stopped,
valveState: ValveState.closed,
 );
}
break;
case CommandType.emergencyResume:
await _setMeta('emergency', 'normal');
final allZones = await zonesDao.getAllZones();
for (final z in allZones) {
await zonesDao.updateManualState(
z.id,
manualOverride: ManualOverride.none,
autoPolicy: AutoPolicy.active,
);
}
break;
}
}

Object? _parsePayloadOrEmpty(String json) {
try {
return jsonDecode(json);
} catch (_) {
return {};
}
}

String? _validatePayload(Command cmd) {
if (cmd.type == CommandType.setMoistureThresholds) {
try {
final payload = jsonDecode(cmd.payloadJson) as Map<String, dynamic>;
final start = payload['start'];
final stop = payload['stop'];
if (start is! int || stop is! int) return 'payload صالح مطلوب';
if (start < 0 || start > 100) return 'حد البدء خارج النطاق (0-100)';
if (stop < 0 || stop > 100) return 'حد الإيقاف خارج النطاق (0-100)';
if (start >= stop) return 'حد البدء يجب أن يكون أقل من حد الإيقاف';
} catch (_) {
return 'payload غير صالح';
}
}
return null;
}

Future<String?> _getMeta(String key) async {
final row = await (_db.select(_db.appMeta)
..where((t) => t.key.equals(key)))
    .getSingleOrNull();
return row?.value;
}

Future<void> _setMeta(String key, String value) async {
await _db.into(_db.appMeta).insertOnConflictUpdate(
db.AppMetaCompanion(key: Value(key), value: Value(value)),
);
}

db.CommandsCompanion _toCompanion(Command cmd) {
return db.CommandsCompanion(
id: Value(cmd.id),
type: Value(cmd.type.wireName),
zoneId: Value(cmd.zoneId),
payloadJson: Value(cmd.payloadJson),
status: Value(cmd.status),
createdAt: Value(cmd.createdAt),
expiresAt: Value(cmd.expiresAt),
);
}

Command _mapRow(db.Command row) {
return Command(
id: row.id,
type: CommandType.fromWire(row.type)!,
zoneId: row.zoneId,
payloadJson: row.payloadJson,
status: row.status,
createdAt: row.createdAt,
expiresAt: row.expiresAt,
ackedAt: row.ackedAt,
reason: row.reason,
);
}
}