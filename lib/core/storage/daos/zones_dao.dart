// lib/core/storage/daos/zones_dao.dart
import 'package:drift/drift.dart';

import '../../domain/auto_policy.dart';
import '../../domain/device_state.dart';
import '../../domain/manual_override.dart';
import '../database.dart';

part 'zones_dao.g.dart';

@DriftAccessor(tables: [Zones])
class ZonesDao extends DatabaseAccessor<AppDatabase> with _$ZonesDaoMixin {
  ZonesDao(super.db);

  Future<List<Zone>> getAllZones() => select(zones).get();

  Stream<List<Zone>> watchAllZones() => select(zones).watch();

  Future<Zone?> getZoneById(String id) =>
      (select(zones)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<void> upsertZone(ZonesCompanion zone) =>
      into(zones).insertOnConflictUpdate(zone);

  Future<void> upsertAllZones(List<ZonesCompanion> list) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(zones, list);
    });
  }

  Future<void> updateManualState(
      String zoneId, {
        ManualOverride? manualOverride,
        AutoPolicy? autoPolicy,
        PumpState? pumpState,
        ValveState? valveState,
      }) async {
    await (update(zones)..where((t) => t.id.equals(zoneId))).write(
      ZonesCompanion(
        manualOverride: manualOverride != null
            ? Value(manualOverride)
            : const Value.absent(),
        autoPolicy: autoPolicy != null
            ? Value(autoPolicy)
            : const Value.absent(),
        pumpState: pumpState != null
            ? Value(pumpState)
            : const Value.absent(),
        valveState: valveState != null
            ? Value(valveState)
            : const Value.absent(),
      ),
    );
  }

  Future<void> updateThresholds(
      String zoneId, {
        required int start,
        required int stop,
      }) async {
    await (update(zones)..where((t) => t.id.equals(zoneId))).write(
      ZonesCompanion(
        moistureStart: Value(start),
        moistureStop: Value(stop),
      ),
    );
  }
}