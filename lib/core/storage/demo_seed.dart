// lib/core/storage/demo_seed.dart
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../../shared/demo/demo_alerts_data.dart';
import '../../shared/demo/demo_zone_data.dart';
import '../constants/zone_ids.dart';
import '../domain/auto_policy.dart';
import '../domain/device_state.dart';
import '../domain/manual_override.dart';
import 'database.dart';

class DemoSeedData {
  final List<ZonesCompanion> zones;
  final List<TelemetryPointsCompanion> telemetry;
  final List<AlertsCompanion> alerts;

  const DemoSeedData({
    required this.zones,
    required this.telemetry,
    required this.alerts,
  });
}

DemoSeedData buildDemoSeedData() {
  final now = DateTime.now().toUtc();

  final zones = <ZonesCompanion>[];
  for (final zoneId in ZoneIds.all) {
    final detail = demoZoneDetailFor(zoneId);
    if (detail == null) continue;
    zones.add(ZonesCompanion(
      id: Value(zoneId),
      displayName: Value(detail.displayName),
      moistureStart: Value(detail.moistureStart),
      moistureStop: Value(detail.moistureStop),
      isHealthy: Value(detail.isHealthy),
      autoPolicy: const Value(AutoPolicy.active),
      manualOverride: const Value(ManualOverride.none),
      pumpState: Value(_mapPumpState(detail.pumpState)),
      valveState: const Value(ValveState.unknown),
      valveNote: Value(detail.valveState),
      ecStatus: Value(detail.ecStatus),
      lastEc: Value(detail.ec),
      lastMoisture: Value(detail.moisture),
      lastReadingAt: Value(now),
    ));
  }

  final telemetry = <TelemetryPointsCompanion>[];
  for (final zoneId in ZoneIds.all) {
    final detail = demoZoneDetailFor(zoneId);
    if (detail == null) continue;
    final base = detail.moisture.toDouble();
    for (var i = 0; i < 168; i++) {
      final ts = now.subtract(Duration(hours: 167 - i));
      final wiggle = math.sin(i / 24.0) * 8 + math.cos(i / 48.0) * 3;
      final v = (base + wiggle).clamp(0.0, 100.0).toDouble();
      telemetry.add(TelemetryPointsCompanion(
        zoneId: Value(zoneId),
        sensorType: const Value('soil_moisture'),
        value: Value(v),
        unit: const Value('%'),
        quality: const Value('ok'),
        timestamp: Value(ts),
      ));
    }
  }

  final alerts = demoAlerts().map((a) => AlertsCompanion(
    id: Value(a.id),
    code: Value(a.code),
    severity: Value(a.severity.name),
    zoneId: Value(a.zoneId),
    title: Value(a.title),
    description: Value(a.description),
    cause: Value(a.cause),
    suggestedAction: Value(a.suggestedAction),
    createdAt: Value(a.createdAt),
    lastSeenAt: Value(a.lastSeenAt),
    repeatCount: Value(a.repeatCount),
    reviewStatus: Value(a.reviewStatus.name),
    resolveStatus: Value(a.resolveStatus.name),
  )).toList();

  return DemoSeedData(
    zones: zones,
    telemetry: telemetry,
    alerts: alerts,
  );
}

PumpState _mapPumpState(String arabic) {
  if (arabic.contains('تعمل')) return PumpState.running;
  if (arabic.contains('متوقفة')) return PumpState.stopped;
  return PumpState.unknown;
}

/// يبذر قاعدة البيانات إن كانت فارغة.
Future<void> seedDemoDataIfEmpty(AppDatabase db) async {
  final existing = await (db.select(db.zones)..limit(1)).get();
  if (existing.isEmpty) {
    final data = buildDemoSeedData();
    await db.batch((b) {
      b.insertAll(db.zones, data.zones);
      b.insertAll(db.telemetryPoints, data.telemetry);
      b.insertAll(db.alerts, data.alerts);
    });
  }

  // Meta seeds — ضرورية لمنطق CommandService.
  final existingMeta = await (db.select(db.appMeta)..limit(1)).get();
  if (existingMeta.isEmpty) {
    await db.batch((b) {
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
}