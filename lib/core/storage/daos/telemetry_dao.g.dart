// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'telemetry_dao.dart';

// ignore_for_file: type=lint
mixin _$TelemetryDaoMixin on DatabaseAccessor<AppDatabase> {
  $TelemetryPointsTable get telemetryPoints => attachedDatabase.telemetryPoints;
  TelemetryDaoManager get managers => TelemetryDaoManager(this);
}

class TelemetryDaoManager {
  final _$TelemetryDaoMixin _db;
  TelemetryDaoManager(this._db);
  $$TelemetryPointsTableTableManager get telemetryPoints =>
      $$TelemetryPointsTableTableManager(
        _db.attachedDatabase,
        _db.telemetryPoints,
      );
}
