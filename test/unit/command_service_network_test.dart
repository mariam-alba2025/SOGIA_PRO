 // test/unit/command_service_network_test.dart
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/domain/auto_policy.dart';
import 'package:pro_sogia/core/domain/command_status.dart';
import 'package:pro_sogia/core/domain/device_state.dart';
import 'package:pro_sogia/core/domain/manual_override.dart';
import 'package:pro_sogia/core/network/api_client.dart';
import 'package:pro_sogia/core/network/mock/mock_api_interceptor.dart';
import 'package:pro_sogia/core/network/mock/mock_server_state.dart';
import 'package:pro_sogia/core/result.dart';
import 'package:pro_sogia/core/storage/daos/zones_dao.dart';
import 'package:pro_sogia/core/storage/database.dart' hide Command;
import 'package:pro_sogia/features/zones/data/command_service.dart';
import 'package:pro_sogia/features/zones/domain/command.dart';

Future<({AppDatabase db, MockServerState state, CommandService service})>
_setup() async {
final db = AppDatabase(NativeDatabase.memory());
final state = MockServerState()
..latency = Duration.zero
..allowAnonymous = true;
final dio = Dio(BaseOptions(baseUrl: 'https://mock.suqya.local'));
dio.interceptors.add(MockApiInterceptor(state));
final service = CommandService(db, api: ApiClient(dio));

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
const AppMetaCompanion(
key: Value('emergency'),
value: Value('normal'),
),
const AppMetaCompanion(
key: Value('tankBlocked'),
value: Value('false'),
),
]);
});

return (db: db, state: state, service: service);
}

Future<void> _setMeta(AppDatabase db, String key, String value) async {
await (db.update(db.appMeta)..where((t) => t.key.equals(key)))
    .write(AppMetaCompanion(value: Value(value)));
}

void main() {
group('CommandService via network — happy path', () {
test('start_irrigation → executed + zone updated', () async {
final s = await _setup();
addTearDown(s.db.close);

final r = await s.service.send(Command.startIrrigation('zone_1'));
expect(r, isA<Ok<Command>>());
expect((r as Ok<Command>).value.status, CommandStatus.executed);

final zone = await ZonesDao(s.db).getZoneById('zone_1');
expect(zone!.pumpState, PumpState.running);
expect(zone.manualOverride, ManualOverride.running);
});

test('set_moisture_thresholds → zone thresholds updated', () async {
final s = await _setup();
addTearDown(s.db.close);

final r = await s.service.send(Command.setMoistureThresholds(
zoneId: 'zone_1',
start: 25,
stop: 50,
));
expect((r as Ok<Command>).value.status, CommandStatus.executed);

final zone = await ZonesDao(s.db).getZoneById('zone_1');
expect(zone!.moistureStart, 25);
expect(zone.moistureStop, 50);
});
});

group('CommandService via network — safety blocks', () {
test('emergency active → rejected locally (no network)', () async {
final s = await _setup();
addTearDown(s.db.close);
await _setMeta(s.db, 'emergency', 'active');
 final r = await s.service.send(Command.startIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
expect(r.value.reason, contains('الطوارئ'));

// No command stored in mock server.
expect(s.state.commandById(r.value.id), isNull);
});

test('tank blocked → rejected locally', () async {
final s = await _setup();
addTearDown(s.db.close);
await _setMeta(s.db, 'tankBlocked', 'true');

final r = await s.service.send(Command.startIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.rejected);
expect(r.value.reason, contains('الخزان'));
expect(s.state.commandById(r.value.id), isNull);
});
});

group('CommandService via network — failures', () {
test('server offline → Err(NetworkFailure) + command marked failed',
() async {
final s = await _setup();
addTearDown(s.db.close);
s.state.online = false;

final cmd = Command.startIrrigation('zone_1');
final r = await s.service.send(cmd);
expect(r, isA<Err<Command>>());

final row = await (s.db.select(s.db.commands)
..where((t) => t.id.equals(cmd.id)))
    .getSingleOrNull();
expect(row, isNotNull);
expect(row!.status, CommandStatus.failed);
});

test('no ApiClient (offline mode) → local simulation works', () async {
final db = AppDatabase(NativeDatabase.memory());
addTearDown(db.close);
final service = CommandService(db); // no api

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
const AppMetaCompanion(
key: Value('emergency'),
value: Value('normal'),
),
const AppMetaCompanion(
key: Value('tankBlocked'),
value: Value('false'),
),
]);
});

final r = await service.send(Command.startIrrigation('zone_1'));
expect((r as Ok<Command>).value.status, CommandStatus.executed);

final zone = await ZonesDao(db).getZoneById('zone_1');
expect(zone!.pumpState, PumpState.running);
});
});
}