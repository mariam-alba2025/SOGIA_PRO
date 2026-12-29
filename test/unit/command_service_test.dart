 // test/unit/command_service_test.dart
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/domain/auto_policy.dart';
import 'package:pro_sogia/core/domain/command_status.dart';
import 'package:pro_sogia/core/domain/device_state.dart';
import 'package:pro_sogia/core/domain/manual_override.dart';
import 'package:pro_sogia/core/result.dart';
import 'package:pro_sogia/core/storage/daos/zones_dao.dart';
import 'package:pro_sogia/core/storage/database.dart' hide Command;
import 'package:pro_sogia/features/zones/data/command_service.dart';
import 'package:pro_sogia/features/zones/domain/command.dart';

Future<void> _seedTestData(AppDatabase db) async {
await db.batch((b) {
b.insertAll(db.zones, [
ZonesCompanion(
id: const Value('zone_1'),
displayName: const Value('Zone 1'),
moistureStart: const Value(30),
moistureStop: const Value(45),
isHealthy: const Value(true),
autoPolicy: const Value(AutoPolicy.active),
manualOverride: const Value(ManualOverride.none),
pumpState: const Value(PumpState.stopped),
valveState: const Value(ValveState.closed),
valveNote: const Value('note'),
ecStatus: const Value('منخفضة'),
lastEc: const Value(1.2),
lastMoisture: const Value(68),
lastReadingAt: Value(DateTime.now().toUtc()),
),
]);
b.insertAll(db.appMeta, [
AppMetaCompanion(
key: const Value('emergency'),
value: const Value('normal'),
),
AppMetaCompanion(
key: const Value('tankBlocked'),
value: const Value('false'),
),
]);
});
}

Future<void> _setMeta(AppDatabase db, String key, String value) async {
await (db.update(db.appMeta)..where((t) => t.key.equals(key)))
    .write(AppMetaCompanion(value: Value(value)));
}

void main() {
late AppDatabase db;
late CommandService service;

setUp(() async {
db = AppDatabase(NativeDatabase.memory());
await _seedTestData(db);
service = CommandService(db);
});

tearDown(() async {
await db.close();
});

group('start_irrigation', () {
test('succeeds when normal → executed', () async {
final r = await service.send(Command.startIrrigation('zone_1'));
expect(r, isA<Ok<Command>>());
expect((r as Ok<Command>).value.status, CommandStatus.executed);
expect(r.value.ackedAt, isNotNull);
});

test('updates zone state', () async {
await service.send(Command.startIrrigation('zone_1'));
final zone = await ZonesDao(db).getZoneById('zone_1');
expect(zone!.manualOverride, ManualOverride.running);
expect(zone.autoPolicy, AutoPolicy.suspendedByManual);
expect(zone.pumpState, PumpState.running);
expect(zone.valveState, ValveState.open);
});

test('rejected when emergency active', () async {
await _setMeta(db, 'emergency', 'active');
final r = await service.send(Command.startIrrigation('zone_1'));
expect(r, isA<Ok<Command>>());
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
expect(r.value.reason, contains('الطوارئ'));
});

test('rejected when tank blocked', () async {
await _setMeta(db, 'tankBlocked', 'true');
final r = await service.send(Command.startIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
expect(r.value.reason, contains('الخزان'));
});
});

group('stop_irrigation', () {
test('succeeds → executed, zone stopped', () async {
await service.send(Command.startIrrigation('zone_1'));
final r = await service.send(Command.stopIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.executed);
 final zone = await ZonesDao(db).getZoneById('zone_1');
expect(zone!.manualOverride, ManualOverride.stoppedByUser);
expect(zone.autoPolicy, AutoPolicy.suspendedByUser);
expect(zone.pumpState, PumpState.stopped);
});
});

group('resume_auto', () {
test('succeeds → autoPolicy=active', () async {
await service.send(Command.startIrrigation('zone_1'));
await service.send(Command.stopIrrigation('zone_1'));
final r = await service.send(Command.resumeAuto('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.executed);

final zone = await ZonesDao(db).getZoneById('zone_1');
expect(zone!.autoPolicy, AutoPolicy.active);
expect(zone.manualOverride, ManualOverride.none);
});

test('rejected when tank blocked', () async {
await _setMeta(db, 'tankBlocked', 'true');
final r = await service.send(Command.resumeAuto('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
});
});

group('set_moisture_thresholds', () {
test('valid → updates zone thresholds', () async {
final r = await service.send(Command.setMoistureThresholds(
zoneId: 'zone_1',
start: 25,
stop: 50,
));
expect((r as Ok<Command>).value.status, CommandStatus.executed);

final zone = await ZonesDao(db).getZoneById('zone_1');
expect(zone!.moistureStart, 25);
expect(zone.moistureStop, 50);
});

test('invalid start >= stop → rejected before insert', () async {
final r = await service.send(Command.setMoistureThresholds(
zoneId: 'zone_1',
start: 50,
stop: 50,
));
expect(r, isA<Err<Command>>());
final count = (await db.select(db.commands).get()).length;
expect(count, 0);
});

test('invalid start < 0 → rejected', () async {
final r = await service.send(Command.setMoistureThresholds(
zoneId: 'zone_1',
start: -1,
stop: 50,
));
expect(r, isA<Err<Command>>());
});

test('invalid stop > 100 → rejected', () async {
final r = await service.send(Command.setMoistureThresholds(
zoneId: 'zone_1',
start: 30,
stop: 150,
));
expect(r, isA<Err<Command>>());
});
});

group('idempotency', () {
test('same command_id executed → Ok (returns existing)', () async {
final cmd = Command.startIrrigation('zone_1');
final r1 = await service.send(cmd);
final r2 = await service.send(cmd);
expect((r1 as Ok<Command>).value.status, CommandStatus.executed);
expect((r2 as Ok<Command>).value.status, CommandStatus.executed);
expect(r2.value.id, cmd.id);

final count = (await db.select(db.commands).get()).length;
expect(count, 1);
});

test('same command_id different type → Err', () async {
final cmd1 = Command.startIrrigation('zone_1');
await service.send(cmd1);

final cmd2 = Command(
id: cmd1.id,
type: CommandType.stopIrrigation,
zoneId: 'zone_1',
payloadJson: '{}',
status: CommandStatus.sent,
createdAt: cmd1.createdAt,
expiresAt: cmd1.expiresAt,
);
final r = await service.send(cmd2);
expect(r, isA<Err<Command>>());
});
});

group('expiry', () {
test('expiresAt in past → rejected before insert', () async {
final now = DateTime.now().toUtc();
final cmd = Command(
id: 'expired-1',
type: CommandType.startIrrigation,
zoneId: 'zone_1',
payloadJson: '{}',
status: CommandStatus.sent,
createdAt: now.subtract(const Duration(hours: 1)),
expiresAt: now.subtract(const Duration(minutes: 1)),
);
final r = await service.send(cmd);
expect(r, isA<Err<Command>>());

final count = (await db.select(db.commands).get()).length;
expect(count, 0);
});
});
}