// test/unit/alert_dedup_test.dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/storage/database.dart' hide Alert;
import 'package:pro_sogia/features/alerts/data/alert_service.dart';
import 'package:pro_sogia/features/alerts/domain/alert.dart';

Alert _sample({
String id = 'a1',
String code = 'low_soil_moisture',
String? zoneId = 'zone_1',
AlertSeverity severity = AlertSeverity.critical,
String title = 'جفاف',
String description = 'moisture 25%',
String cause = '25%',
String action = 'irrigate',
DateTime? createdAt,
DateTime? lastSeenAt,
int repeatCount = 1,
AlertReviewStatus review = AlertReviewStatus.notReviewed,
AlertResolveStatus resolve = AlertResolveStatus.unresolved,
}) {
final t = DateTime.utc(2026, 1, 1, 12);
return Alert(
id: id,
code: code,
severity: severity,
zoneId: zoneId,
title: title,
description: description,
cause: cause,
suggestedAction: action,
createdAt: createdAt ?? t,
lastSeenAt: lastSeenAt ?? t,
repeatCount: repeatCount,
reviewStatus: review,
resolveStatus: resolve,
);
}

void main() {
late AppDatabase db;
late AlertService service;

setUp(() {
db = AppDatabase(NativeDatabase.memory());
service = AlertService(db);
});

tearDown(() async {
await db.close();
});

group('AlertService.report — dedup', () {
test('same code+zone twice → single alert, repeatCount=2', () async {
await service.report(_sample());
await service.report(_sample(
id: 'a2',
description: 'moisture 22%',
cause: '22%',
lastSeenAt: DateTime.utc(2026, 1, 1, 12, 5),
));

final rows = await db.select(db.alerts).get();
expect(rows.length, 1);
expect(rows.first.repeatCount, 2);
expect(rows.first.description, 'moisture 22%');
});

test('different zone → two separate alerts', () async {
await service.report(_sample(zoneId: 'zone_1'));
await service.report(_sample(id: 'a2', zoneId: 'zone_2'));

final rows = await db.select(db.alerts).get();
expect(rows.length, 2);
});

test('different code → two separate alerts', () async {
await service.report(_sample(code: 'low_soil_moisture'));
await service.report(_sample(id: 'a2', code: 'high_ec'));

final rows = await db.select(db.alerts).get();
expect(rows.length, 2);
});

test('global alert (zoneId=null) dedup by code only', () async {
await service.report(_sample(zoneId: null, code: 'low_battery'));
await service.report(_sample(id: 'a2', zoneId: null, code: 'low_battery'));

final rows = await db.select(db.alerts).get();
expect(rows.length, 1);
expect(rows.first.repeatCount, 2);
});
});

group('AlertService.report — after resolve', () {
test('resolved alert then same report → new alert', () async {
await service.report(_sample());
await service.markResolved('a1');

await service.report(_sample(
id: 'a2',
lastSeenAt: DateTime.utc(2026, 1, 1, 13),
));

final rows = await db.select(db.alerts).get();
expect(rows.length, 2);

final resolved = rows.where((r) => r.resolveStatus == 'resolved').toList();
final active = rows.where((r) => r.resolveStatus == 'unresolved').toList();
expect(resolved.length, 1);
expect(active.length, 1);
expect(active.first.id, 'a2');
});
});

group('AlertService — review vs resolve', () {
test('markReviewed does not change resolveStatus', () async {
await service.report(_sample());
await service.markReviewed('a1');

final row = await (db.select(db.alerts)
..where((t) => t.id.equals('a1')))
    .getSingle();
expect(row.reviewStatus, 'reviewed');
expect(row.resolveStatus, 'unresolved');
});

test('markResolved changes resolveStatus only', () async {
await service.report(_sample());
await service.markResolved('a1');
 final row = await (db.select(db.alerts)
..where((t) => t.id.equals('a1')))
    .getSingle();
expect(row.reviewStatus, 'notReviewed');
expect(row.resolveStatus, 'resolved');
});

test('markReviewed on already-reviewed is idempotent', () async {
await service.report(_sample());
await service.markReviewed('a1');
await service.markReviewed('a1');

final row = await (db.select(db.alerts)
..where((t) => t.id.equals('a1')))
    .getSingle();
expect(row.reviewStatus, 'reviewed');
});
});
}