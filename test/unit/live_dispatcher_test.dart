 // test/unit/live_dispatcher_test.dart
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/domain/command_status.dart';
import 'package:pro_sogia/core/network/live/live_dispatcher.dart';
import 'package:pro_sogia/core/network/live/live_message.dart';
import 'package:pro_sogia/core/storage/database.dart' hide Alert;

void main() {
late AppDatabase db;
late LiveDispatcher dispatcher;

setUp(() {
db = AppDatabase(NativeDatabase.memory());
dispatcher = LiveDispatcher(db);
});

tearDown(() async {
await db.close();
});

group('telemetry', () {
test('ingests soil_moisture reading into Drift', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.telemetry,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {
'zone_id': 'zone_1',
'ts': '2026-12-25T10:00:00Z',
'readings': [
{
'sensor_type': 'soil_moisture',
'value': 45.5,
'unit': '%',
'quality': 'ok',
},
],
},
));

final rows = await db.select(db.telemetryPoints).get();
expect(rows.length, 1);
expect(rows.first.zoneId, 'zone_1');
expect(rows.first.value, 45.5);
});

test('ingests multiple readings', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.telemetry,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {
'zone_id': 'zone_1',
'ts': '2026-12-25T10:00:00Z',
'readings': [
{'sensor_type': 'soil_moisture', 'value': 45.5, 'unit': '%', 'quality': 'ok'},
{'sensor_type': 'ec', 'value': 1.5, 'unit': 'dS/m', 'quality': 'ok'},
],
},
));

final rows = await db.select(db.telemetryPoints).get();
expect(rows.length, 2);
});

test('ignores empty readings list', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.telemetry,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {'zone_id': 'zone_1', 'readings': []},
));

final rows = await db.select(db.telemetryPoints).get();
expect(rows, isEmpty);
});

test('ignores missing zone_id', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.telemetry,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {
'readings': [
{'sensor_type': 'soil_moisture', 'value': 45.5, 'unit': '%', 'quality': 'ok'},
],
},
));

final rows = await db.select(db.telemetryPoints).get();
expect(rows, isEmpty);
});
});

group('command_status', () {
test('updates existing command status', () async {
await db.into(db.commands).insert(CommandsCompanion(
id: const Value('cmd-1'),
type: const Value('start_irrigation'),
zoneId: const Value('zone_1'),
payloadJson: const Value('{}'),
status: const Value(CommandStatus.sent),
createdAt: Value(DateTime.utc(2026, 12, 25, 10, 0)),
expiresAt: Value(DateTime.utc(2026, 12, 25, 10, 1)),
));

await dispatcher.dispatch(LiveMessage(
type: LiveEventType.commandStatus,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0, 30),
payload: {
'command_id': 'cmd-1',
'status': 'executed',
'acked_at': '2026-12-25T10:00:30Z',
},
));

final row = await (db.select(db.commands)
..where((t) => t.id.equals('cmd-1')))
    .getSingle();
expect(row.status, CommandStatus.executed);
expect(row.ackedAt, isNotNull);
});
 test('ignores unknown command id', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.commandStatus,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {'command_id': 'unknown', 'status': 'executed'},
));

final rows = await db.select(db.commands).get();
expect(rows, isEmpty);
});

test('ignores invalid status name', () async {
await db.into(db.commands).insert(CommandsCompanion(
id: const Value('cmd-1'),
type: const Value('start_irrigation'),
zoneId: const Value('zone_1'),
payloadJson: const Value('{}'),
status: const Value(CommandStatus.sent),
createdAt: Value(DateTime.utc(2026, 12, 25, 10, 0)),
expiresAt: Value(DateTime.utc(2026, 12, 25, 10, 1)),
));

await dispatcher.dispatch(LiveMessage(
type: LiveEventType.commandStatus,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {'command_id': 'cmd-1', 'status': 'invalid_status'},
));

final row = await (db.select(db.commands)
..where((t) => t.id.equals('cmd-1')))
    .getSingle();
expect(row.status, CommandStatus.sent);
});
});

group('alert_updated', () {
Map<String, dynamic> alertPayload({
String id = 'a1',
String code = 'low_moisture',
String severity = 'critical',
String zoneId = 'zone_1',
String lastSeen = '2026-12-25T10:00:00Z',
int repeat = 1,
}) =>
{
'id': id,
'code': code,
'severity': severity,
'zone_id': zoneId,
'title': 'جفاف',
'description': 'moisture 20%',
'suggested_action': 'irrigate',
'created_at': '2026-12-25T10:00:00Z',
'last_seen_at': lastSeen,
'repeat_count': repeat,
'review_status': 'notReviewed',
'resolve_status': 'unresolved',
};

test('inserts new alert', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.alertUpdated,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: alertPayload(),
));

final rows = await db.select(db.alerts).get();
expect(rows.length, 1);
expect(rows.first.id, 'a1');
expect(rows.first.severity, 'critical');
});

test('dedupes on same code+zone', () async {
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.alertUpdated,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: alertPayload(),
));
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.alertUpdated,
messageId: 'm2',
timestamp: DateTime.utc(2026, 12, 25, 10, 5),
payload: alertPayload(
id: 'a2',
lastSeen: '2026-12-25T10:05:00Z',
),
));

final rows = await db.select(db.alerts).get();
expect(rows.length, 1);
expect(rows.first.repeatCount, 2);
});
});

group('device_status', () {
test('updates emergency meta', () async {
await db.into(db.appMeta).insertOnConflictUpdate(
const AppMetaCompanion(
key: Value('emergency'),
value: Value('normal'),
),
);

await dispatcher.dispatch(LiveMessage(
type: LiveEventType.deviceStatus,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {'emergency': 'active'},
));

final row = await (db.select(db.appMeta)
..where((t) => t.key.equals('emergency')))
    .getSingle();
expect(row.value, 'active');
});

test('updates tankBlocked meta', () async {
await db.into(db.appMeta).insertOnConflictUpdate(
const AppMetaCompanion(
key: Value('tankBlocked'),
value: Value('false'),
),
);
await dispatcher.dispatch(LiveMessage(
type: LiveEventType.deviceStatus,
messageId: 'm1',
timestamp: DateTime.utc(2026, 12, 25, 10, 0),
payload: {'tank_blocked': true},
));

final row = await (db.select(db.appMeta)
..where((t) => t.key.equals('tankBlocked')))
    .getSingle();
expect(row.value, 'true');
});
});
}