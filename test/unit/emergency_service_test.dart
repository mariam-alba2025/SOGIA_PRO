 // test/unit/emergency_service_test.dart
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

Future<void> _seed(AppDatabase db) async {
await db.batch((b) {
b.insertAll(db.zones, [
for (final id in ['zone_1', 'zone_2', 'zone_3', 'zone_4'])
ZonesCompanion(
id: Value(id),
displayName: Value('Zone $id'),
moistureStart: const Value(30),
moistureStop: const Value(45),
isHealthy: const Value(true),
autoPolicy: const Value(AutoPolicy.active),
manualOverride: const Value(ManualOverride.none),
pumpState: id == 'zone_3'
? const Value(PumpState.running)
    : const Value(PumpState.stopped),
valveState: id == 'zone_3'
? const Value(ValveState.open)
    : const Value(ValveState.closed),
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

Future<void> _setMeta(AppDatabase db, String k, String v) async {
await (db.update(db.appMeta)..where((t) => t.key.equals(k)))
    .write(AppMetaCompanion(value: Value(v)));
}

Future<String?> _getMeta(AppDatabase db, String k) async {
final row = await (db.select(db.appMeta)..where((t) => t.key.equals(k)))
    .getSingleOrNull();
return row?.value;
}

void main() {
late AppDatabase db;
late CommandService service;

setUp(() async {
db = AppDatabase(NativeDatabase.memory());
await _seed(db);
service = CommandService(db);
});

tearDown(() async {
await db.close();
});

group('emergency_stop', () {
test('sets meta.emergency=active', () async {
final r = await service.send(Command.emergencyStop());
expect((r as Ok<Command>).value.status, CommandStatus.executed);
expect(await _getMeta(db, 'emergency'), 'active');
});

test('stops all zones (pump=stopped, valve=closed)', () async {
await service.send(Command.emergencyStop());
final zones = await ZonesDao(db).getAllZones();
for (final z in zones) {
expect(z.pumpState, PumpState.stopped);
expect(z.valveState, ValveState.closed);
expect(z.manualOverride, ManualOverride.stoppedByUser);
expect(z.autoPolicy, AutoPolicy.suspendedByUser);
}
});

test('always succeeds even when tankBlocked', () async {
await _setMeta(db, 'tankBlocked', 'true');
final r = await service.send(Command.emergencyStop());
expect((r as Ok<Command>).value.status, CommandStatus.executed);
});

test('subsequent start_irrigation is rejected while active', () async {
await service.send(Command.emergencyStop());
final r = await service.send(Command.startIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
expect(r.value.reason, contains('الطوارئ'));
});
});
group('emergency_resume', () {
test('sets meta.emergency=normal, all zones auto', () async {
await service.send(Command.emergencyStop());
final r = await service.send(Command.emergencyResume());
expect((r as Ok<Command>).value.status, CommandStatus.executed);
expect(await _getMeta(db, 'emergency'), 'normal');

final zones = await ZonesDao(db).getAllZones();
for (final z in zones) {
expect(z.autoPolicy, AutoPolicy.active);
expect(z.manualOverride, ManualOverride.none);
}
});

test('does not start pumps immediately', () async {
await service.send(Command.emergencyStop());
await service.send(Command.emergencyResume());

final zones = await ZonesDao(db).getAllZones();
for (final z in zones) {
expect(z.pumpState, isNot(PumpState.running));
}
});

test('rejected when tankBlocked', () async {
await service.send(Command.emergencyStop());
await _setMeta(db, 'tankBlocked', 'true');

final r = await service.send(Command.emergencyResume());
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
expect(r.value.reason, contains('الخزان'));

// Emergency flag stays active.
expect(await _getMeta(db, 'emergency'), 'active');
});

test('after resume, start_irrigation works again', () async {
await service.send(Command.emergencyStop());
await service.send(Command.emergencyResume());

final r = await service.send(Command.startIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.executed);
});
});
}