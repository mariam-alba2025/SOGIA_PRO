// lib/core/storage/database.dart
import 'package:drift/drift.dart';

import '../domain/auto_policy.dart';
import '../domain/command_status.dart';
import '../domain/device_state.dart';
import '../domain/manual_override.dart';

part 'database.g.dart';

class AppMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

class Zones extends Table {
  TextColumn get id => text()();
  TextColumn get displayName => text()();
  IntColumn get moistureStart => integer()();
  IntColumn get moistureStop => integer()();
  BoolColumn get isHealthy => boolean()();
  TextColumn get autoPolicy => textEnum<AutoPolicy>()();
  TextColumn get manualOverride => textEnum<ManualOverride>()();
  TextColumn get pumpState => textEnum<PumpState>()();
  TextColumn get valveState => textEnum<ValveState>()();
  TextColumn get valveNote => text()();
  TextColumn get ecStatus => text()();
  RealColumn get lastEc => real()();
  IntColumn get lastMoisture => integer()();
  DateTimeColumn get lastReadingAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class TelemetryPoints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get zoneId => text()();
  TextColumn get sensorType => text()();
  RealColumn get value => real().nullable()();
  TextColumn get unit => text()();
  TextColumn get quality => text()();
  DateTimeColumn get timestamp => dateTime()();
}

class Alerts extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get severity => text()();
  TextColumn get zoneId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get cause => text().nullable()();
  TextColumn get suggestedAction => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastSeenAt => dateTime()();
  IntColumn get repeatCount => integer().withDefault(const Constant(1))();
  TextColumn get reviewStatus => text()();
  TextColumn get resolveStatus => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// الأوامر المُرسَلة إلى ESP32 (سجل تدقيق + دورة حياة).
class Commands extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()();
  TextColumn get zoneId => text().nullable()();
  TextColumn get payloadJson => text()();
  TextColumn get status => textEnum<CommandStatus>()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get expiresAt => dateTime()();
  DateTimeColumn get ackedAt => dateTime().nullable()();
  TextColumn get reason => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [AppMeta, Zones, TelemetryPoints, Alerts, Commands])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 3;
}