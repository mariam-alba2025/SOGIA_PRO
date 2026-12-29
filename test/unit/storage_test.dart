 // test/unit/storage_test.dart
 import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/domain/auto_policy.dart';
import 'package:pro_sogia/core/domain/device_state.dart';
import 'package:pro_sogia/core/domain/manual_override.dart';
import 'package:pro_sogia/core/storage/daos/alerts_dao.dart';
import 'package:pro_sogia/core/storage/daos/telemetry_dao.dart';
import 'package:pro_sogia/core/storage/daos/zones_dao.dart';
import 'package:pro_sogia/core/storage/database.dart';
import 'package:pro_sogia/core/storage/demo_seed.dart';

void main() {
late AppDatabase db;

setUp(() {
db = AppDatabase(NativeDatabase.memory());
});

tearDown(() async {
await db.close();
});

ZonesCompanion zoneCompanion({
String id = 'zone_1',
String displayName = 'Zone 1',
int moistureStart = 30,
int moistureStop = 45,
bool isHealthy = true,
int lastMoisture = 68,
}) {
return ZonesCompanion(
id: Value(id),
displayName: Value(displayName),
moistureStart: Value(moistureStart),
moistureStop: Value(moistureStop),
isHealthy: Value(isHealthy),
autoPolicy: const Value(AutoPolicy.active),
manualOverride: const Value(ManualOverride.none),
pumpState: const Value(PumpState.stopped),
valveState: const Value(ValveState.unknown),
valveNote: const Value('note'),
ecStatus: const Value('منخفضة'),
lastEc: const Value(1.2),
lastMoisture: Value(lastMoisture),
lastReadingAt: Value(DateTime.now().toUtc()),
);
}

group('ZonesDao', () {
test('upsert and read a zone', () async {
final dao = ZonesDao(db);
await dao.upsertZone(zoneCompanion());

final zone = await dao.getZoneById('zone_1');
expect(zone, isNotNull);
expect(zone!.displayName, 'Zone 1');
expect(zone.lastMoisture, 68);
expect(zone.moistureStart, 30);
expect(zone.moistureStop, 45);
});

test('upsert updates existing zone', () async {
final dao = ZonesDao(db);
await dao.upsertZone(zoneCompanion(displayName: 'Old name'));
await dao.upsertZone(zoneCompanion(
displayName: 'New name',
lastMoisture: 40,
));

final zone = await dao.getZoneById('zone_1');
expect(zone!.displayName, 'New name');
expect(zone.lastMoisture, 40);
});

test('upsertAllZones inserts multiple', () async {
final dao = ZonesDao(db);
await dao.upsertAllZones([
zoneCompanion(id: 'zone_1', displayName: 'Zone 1'),
zoneCompanion(id: 'zone_2', displayName: 'Zone 2'),
]);
final all = await dao.getAllZones();
expect(all.length, 2);
});
});

group('TelemetryDao', () {
TelemetryPointsCompanion point(int hour, double value) {
final base = DateTime.utc(2026, 1, 1, 12);
return TelemetryPointsCompanion(
zoneId: const Value('zone_1'),
sensorType: const Value('soil_moisture'),
value: Value(value),
unit: const Value('%'),
quality: const Value('ok'),
timestamp: Value(base.add(Duration(hours: hour))),
);
}

test('insert and query by time range', () async {
final dao = TelemetryDao(db);
final base = DateTime.utc(2026, 1, 1, 12);
await dao.insertPoints([point(-3, 50), point(-1, 55), point(0, 60)]);

final rows = await dao.getPoints(
zoneId: 'zone_1',
sensorType: 'soil_moisture',
from: base.subtract(const Duration(hours: 2)),
to: base,
);
expect(rows.length, 2);
expect(rows.first.value, 55);
expect(rows.last.value, 60);
});

test('query is ordered ascending by timestamp', () async {
final dao = TelemetryDao(db);
final base = DateTime.utc(2026, 1, 1, 12);
await dao.insertPoints([point(0, 60), point(-3, 50), point(-1, 55)]);
 final rows = await dao.getPoints(
zoneId: 'zone_1',
sensorType: 'soil_moisture',
from: base.subtract(const Duration(hours: 4)),
to: base,
);
expect(rows.length, 3);
expect(rows[0].value, 50);
expect(rows[1].value, 55);
expect(rows[2].value, 60);
});

test('deleteOlderThan removes old points', () async {
final dao = TelemetryDao(db);
final base = DateTime.utc(2026, 1, 1, 12);
await dao.insertPoints([point(-5, 40), point(0, 60)]);

final deleted = await dao.deleteOlderThan(
base.subtract(const Duration(hours: 2)),
);
expect(deleted, 1);
final remaining = await db.select(db.telemetryPoints).get();
expect(remaining.length, 1);
});
});

group('AlertsDao', () {
test('upsert and read alerts (default repeatCount = 1)', () async {
final dao = AlertsDao(db);
final now = DateTime.utc(2026, 1, 1, 12);
await dao.upsertAlert(AlertsCompanion(
 id: const Value('a1'),
 code: const Value('test_code'),
 severity: const Value('critical'),
zoneId: const Value('zone_3'),
title: const Value('Test alert'),
description: const Value('desc'),
cause: const Value('cause'),
suggestedAction: const Value('do something'),
createdAt: Value(now),
lastSeenAt: Value(now),
reviewStatus: const Value('new'),
resolveStatus: const Value('unresolved'),
));

final alerts = await dao.getAllAlerts();
expect(alerts.length, 1);
expect(alerts.first.id, 'a1');
expect(alerts.first.severity, 'critical');
expect(alerts.first.repeatCount, 1);
});
});

group('Demo seed', () {
test('seedDemoDataIfEmpty populates 4 zones + telemetry + alerts', () async {
await seedDemoDataIfEmpty(db);

final zones = await db.select(db.zones).get();
expect(zones.length, 4);

final telemetry = await db.select(db.telemetryPoints).get();
expect(telemetry.length, 4 * 168); // 4 zones × 168 hourly points

final alerts = await db.select(db.alerts).get();
expect(alerts.length, 6);
});

test('second seed call does nothing (already seeded)', () async {
await seedDemoDataIfEmpty(db);
await seedDemoDataIfEmpty(db);

final zones = await db.select(db.zones).get();
expect(zones.length, 4);
final alerts = await db.select(db.alerts).get();
expect(alerts.length, 6);
});
});
}