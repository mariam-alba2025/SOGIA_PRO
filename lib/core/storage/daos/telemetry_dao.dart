// lib/core/storage/daos/telemetry_dao.dart
import 'package:drift/drift.dart';

import '../database.dart';

part 'telemetry_dao.g.dart';

@DriftAccessor(tables: [TelemetryPoints])
class TelemetryDao extends DatabaseAccessor<AppDatabase>
    with _$TelemetryDaoMixin {
  TelemetryDao(super.db);

  Future<List<TelemetryPoint>> getPoints({
    required String zoneId,
    required String sensorType,
    required DateTime from,
    required DateTime to,
  }) {
    return (select(telemetryPoints)
      ..where((t) =>
      t.zoneId.equals(zoneId) &
      t.sensorType.equals(sensorType) &
      t.timestamp.isBiggerOrEqualValue(from) &
      t.timestamp.isSmallerOrEqualValue(to))
      ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
        .get();
  }

  Future<void> insertPoints(List<TelemetryPointsCompanion> points) async {
    await batch((b) {
      b.insertAll(telemetryPoints, points);
    });
  }

  Future<int> deleteOlderThan(DateTime cutoff) {
    return (delete(telemetryPoints)
      ..where((t) => t.timestamp.isSmallerThanValue(cutoff)))
        .go();
  }
}