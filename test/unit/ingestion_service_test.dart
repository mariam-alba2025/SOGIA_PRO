 // test/unit/ingestion_service_test.dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/errors/app_failure.dart';
import 'package:pro_sogia/core/result.dart';
import 'package:pro_sogia/core/storage/database.dart';
import 'package:pro_sogia/core/storage/ingestion_service.dart';

void main() {
late AppDatabase db;
late IngestionService service;

setUp(() {
db = AppDatabase(NativeDatabase.memory());
service = IngestionService(db);
});

tearDown(() async {
await db.close();
});

IncomingReading reading({
String zoneId = 'zone_1',
String sensorType = 'soil_moisture',
double? value = 45.0,
String unit = '%',
String quality = 'ok',
DateTime? ts,
}) {
return IncomingReading(
zoneId: zoneId,
sensorType: sensorType,
value: value,
unit: unit,
quality: quality,
timestampUtc: ts ?? DateTime.now().toUtc(),
);
}

group('IngestionService.ingest — accepts', () {
test('valid reading stored in DB', () async {
final r = await service.ingest(reading());
expect(r, isA<Ok>());

final rows = await db.select(db.telemetryPoints).get();
expect(rows.length, 1);
expect(rows.first.value, 45.0);
expect(rows.first.zoneId, 'zone_1');
expect(rows.first.sensorType, 'soil_moisture');
expect(rows.first.quality, 'ok');
});

test('farm-level reading (zoneId = farm)', () async {
final r = await service.ingest(
reading(zoneId: 'farm', sensorType: 'tank_level', value: 80),
);
expect(r, isA<Ok>());
});

test('null value with quality=missing', () async {
final r = await service.ingest(
reading(value: null, quality: 'missing'),
);
expect(r, isA<Ok>());

final rows = await db.select(db.telemetryPoints).get();
expect(rows.first.value, isNull);
expect(rows.first.quality, 'missing');
});

test('reading exactly at 0 and 100 for moisture', () async {
expect(await service.ingest(reading(value: 0)), isA<Ok>());
expect(await service.ingest(reading(value: 100)), isA<Ok>());
});
});

group('IngestionService.ingest — rejects', () {
test('unknown zone_id', () async {
final r = await service.ingest(reading(zoneId: 'zone_99'));
expect(r, isA<Err>());
expect((r as Err).failure, isA<ValidationFailure>());
});

test('unknown sensor_type', () async {
final r = await service.ingest(reading(sensorType: 'rain'));
expect(r, isA<Err>());
expect((r as Err).failure, isA<ValidationFailure>());
});

test('unknown quality', () async {
final r = await service.ingest(reading(quality: 'excellent'));
expect(r, isA<Err>());
});

test('moisture > 100', () async {
final r = await service.ingest(reading(value: 150));
expect(r, isA<Err>());
});

test('moisture < 0', () async {
final r = await service.ingest(reading(value: -5));
expect(r, isA<Err>());
});

test('NaN value', () async {
final r = await service.ingest(reading(value: double.nan));
expect(r, isA<Err>());
});

test('infinite value', () async {
final r = await service.ingest(reading(value: double.infinity));
expect(r, isA<Err>());
});

test('timestamp older than 30 days', () async {
final r = await service.ingest(
reading(ts: DateTime.now().toUtc().subtract(const Duration(days: 31))),
);
expect(r, isA<Err>());
});

test('timestamp far in the future', () async {
final r = await service.ingest(
reading(ts: DateTime.now().toUtc().add(const Duration(minutes: 5))),
);
expect(r, isA<Err>());
});
});

group('IngestionService.ingest — persistence', () {
 test('rejected readings do not enter DB', () async {
await service.ingest(reading(value: 150)); // rejected
await service.ingest(reading()); // accepted
final rows = await db.select(db.telemetryPoints).get();
expect(rows.length, 1);
});

test('multiple valid readings stored', () async {
await service.ingest(reading(value: 40));
await service.ingest(reading(value: 50));
await service.ingest(reading(value: 60));
final rows = await db.select(db.telemetryPoints).get();
expect(rows.length, 3);
});
});
}