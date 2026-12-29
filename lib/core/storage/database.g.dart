// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String key;
  final String value;
  const AppMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(key: Value(key), value: Value(value));
  }

  factory AppMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppMetaData copyWith({String? key, String? value}) =>
      AppMetaData(key: key ?? this.key, value: value ?? this.value);
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ZonesTable extends Zones with TableInfo<$ZonesTable, Zone> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ZonesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moistureStartMeta = const VerificationMeta(
    'moistureStart',
  );
  @override
  late final GeneratedColumn<int> moistureStart = GeneratedColumn<int>(
    'moisture_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moistureStopMeta = const VerificationMeta(
    'moistureStop',
  );
  @override
  late final GeneratedColumn<int> moistureStop = GeneratedColumn<int>(
    'moisture_stop',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isHealthyMeta = const VerificationMeta(
    'isHealthy',
  );
  @override
  late final GeneratedColumn<bool> isHealthy = GeneratedColumn<bool>(
    'is_healthy',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_healthy" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AutoPolicy, String> autoPolicy =
      GeneratedColumn<String>(
        'auto_policy',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AutoPolicy>($ZonesTable.$converterautoPolicy);
  @override
  late final GeneratedColumnWithTypeConverter<ManualOverride, String>
  manualOverride = GeneratedColumn<String>(
    'manual_override',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ManualOverride>($ZonesTable.$convertermanualOverride);
  @override
  late final GeneratedColumnWithTypeConverter<PumpState, String> pumpState =
      GeneratedColumn<String>(
        'pump_state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PumpState>($ZonesTable.$converterpumpState);
  @override
  late final GeneratedColumnWithTypeConverter<ValveState, String> valveState =
      GeneratedColumn<String>(
        'valve_state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ValveState>($ZonesTable.$convertervalveState);
  static const VerificationMeta _valveNoteMeta = const VerificationMeta(
    'valveNote',
  );
  @override
  late final GeneratedColumn<String> valveNote = GeneratedColumn<String>(
    'valve_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ecStatusMeta = const VerificationMeta(
    'ecStatus',
  );
  @override
  late final GeneratedColumn<String> ecStatus = GeneratedColumn<String>(
    'ec_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastEcMeta = const VerificationMeta('lastEc');
  @override
  late final GeneratedColumn<double> lastEc = GeneratedColumn<double>(
    'last_ec',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastMoistureMeta = const VerificationMeta(
    'lastMoisture',
  );
  @override
  late final GeneratedColumn<int> lastMoisture = GeneratedColumn<int>(
    'last_moisture',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReadingAtMeta = const VerificationMeta(
    'lastReadingAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastReadingAt =
      GeneratedColumn<DateTime>(
        'last_reading_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    moistureStart,
    moistureStop,
    isHealthy,
    autoPolicy,
    manualOverride,
    pumpState,
    valveState,
    valveNote,
    ecStatus,
    lastEc,
    lastMoisture,
    lastReadingAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'zones';
  @override
  VerificationContext validateIntegrity(
    Insertable<Zone> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('moisture_start')) {
      context.handle(
        _moistureStartMeta,
        moistureStart.isAcceptableOrUnknown(
          data['moisture_start']!,
          _moistureStartMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_moistureStartMeta);
    }
    if (data.containsKey('moisture_stop')) {
      context.handle(
        _moistureStopMeta,
        moistureStop.isAcceptableOrUnknown(
          data['moisture_stop']!,
          _moistureStopMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_moistureStopMeta);
    }
    if (data.containsKey('is_healthy')) {
      context.handle(
        _isHealthyMeta,
        isHealthy.isAcceptableOrUnknown(data['is_healthy']!, _isHealthyMeta),
      );
    } else if (isInserting) {
      context.missing(_isHealthyMeta);
    }
    if (data.containsKey('valve_note')) {
      context.handle(
        _valveNoteMeta,
        valveNote.isAcceptableOrUnknown(data['valve_note']!, _valveNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_valveNoteMeta);
    }
    if (data.containsKey('ec_status')) {
      context.handle(
        _ecStatusMeta,
        ecStatus.isAcceptableOrUnknown(data['ec_status']!, _ecStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_ecStatusMeta);
    }
    if (data.containsKey('last_ec')) {
      context.handle(
        _lastEcMeta,
        lastEc.isAcceptableOrUnknown(data['last_ec']!, _lastEcMeta),
      );
    } else if (isInserting) {
      context.missing(_lastEcMeta);
    }
    if (data.containsKey('last_moisture')) {
      context.handle(
        _lastMoistureMeta,
        lastMoisture.isAcceptableOrUnknown(
          data['last_moisture']!,
          _lastMoistureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastMoistureMeta);
    }
    if (data.containsKey('last_reading_at')) {
      context.handle(
        _lastReadingAtMeta,
        lastReadingAt.isAcceptableOrUnknown(
          data['last_reading_at']!,
          _lastReadingAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastReadingAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Zone map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Zone(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      moistureStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moisture_start'],
      )!,
      moistureStop: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moisture_stop'],
      )!,
      isHealthy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_healthy'],
      )!,
      autoPolicy: $ZonesTable.$converterautoPolicy.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}auto_policy'],
        )!,
      ),
      manualOverride: $ZonesTable.$convertermanualOverride.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}manual_override'],
        )!,
      ),
      pumpState: $ZonesTable.$converterpumpState.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}pump_state'],
        )!,
      ),
      valveState: $ZonesTable.$convertervalveState.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}valve_state'],
        )!,
      ),
      valveNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valve_note'],
      )!,
      ecStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ec_status'],
      )!,
      lastEc: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_ec'],
      )!,
      lastMoisture: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_moisture'],
      )!,
      lastReadingAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_reading_at'],
      )!,
    );
  }

  @override
  $ZonesTable createAlias(String alias) {
    return $ZonesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AutoPolicy, String, String> $converterautoPolicy =
      const EnumNameConverter<AutoPolicy>(AutoPolicy.values);
  static JsonTypeConverter2<ManualOverride, String, String>
  $convertermanualOverride = const EnumNameConverter<ManualOverride>(
    ManualOverride.values,
  );
  static JsonTypeConverter2<PumpState, String, String> $converterpumpState =
      const EnumNameConverter<PumpState>(PumpState.values);
  static JsonTypeConverter2<ValveState, String, String> $convertervalveState =
      const EnumNameConverter<ValveState>(ValveState.values);
}

class Zone extends DataClass implements Insertable<Zone> {
  final String id;
  final String displayName;
  final int moistureStart;
  final int moistureStop;
  final bool isHealthy;
  final AutoPolicy autoPolicy;
  final ManualOverride manualOverride;
  final PumpState pumpState;
  final ValveState valveState;
  final String valveNote;
  final String ecStatus;
  final double lastEc;
  final int lastMoisture;
  final DateTime lastReadingAt;
  const Zone({
    required this.id,
    required this.displayName,
    required this.moistureStart,
    required this.moistureStop,
    required this.isHealthy,
    required this.autoPolicy,
    required this.manualOverride,
    required this.pumpState,
    required this.valveState,
    required this.valveNote,
    required this.ecStatus,
    required this.lastEc,
    required this.lastMoisture,
    required this.lastReadingAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    map['moisture_start'] = Variable<int>(moistureStart);
    map['moisture_stop'] = Variable<int>(moistureStop);
    map['is_healthy'] = Variable<bool>(isHealthy);
    {
      map['auto_policy'] = Variable<String>(
        $ZonesTable.$converterautoPolicy.toSql(autoPolicy),
      );
    }
    {
      map['manual_override'] = Variable<String>(
        $ZonesTable.$convertermanualOverride.toSql(manualOverride),
      );
    }
    {
      map['pump_state'] = Variable<String>(
        $ZonesTable.$converterpumpState.toSql(pumpState),
      );
    }
    {
      map['valve_state'] = Variable<String>(
        $ZonesTable.$convertervalveState.toSql(valveState),
      );
    }
    map['valve_note'] = Variable<String>(valveNote);
    map['ec_status'] = Variable<String>(ecStatus);
    map['last_ec'] = Variable<double>(lastEc);
    map['last_moisture'] = Variable<int>(lastMoisture);
    map['last_reading_at'] = Variable<DateTime>(lastReadingAt);
    return map;
  }

  ZonesCompanion toCompanion(bool nullToAbsent) {
    return ZonesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      moistureStart: Value(moistureStart),
      moistureStop: Value(moistureStop),
      isHealthy: Value(isHealthy),
      autoPolicy: Value(autoPolicy),
      manualOverride: Value(manualOverride),
      pumpState: Value(pumpState),
      valveState: Value(valveState),
      valveNote: Value(valveNote),
      ecStatus: Value(ecStatus),
      lastEc: Value(lastEc),
      lastMoisture: Value(lastMoisture),
      lastReadingAt: Value(lastReadingAt),
    );
  }

  factory Zone.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Zone(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      moistureStart: serializer.fromJson<int>(json['moistureStart']),
      moistureStop: serializer.fromJson<int>(json['moistureStop']),
      isHealthy: serializer.fromJson<bool>(json['isHealthy']),
      autoPolicy: $ZonesTable.$converterautoPolicy.fromJson(
        serializer.fromJson<String>(json['autoPolicy']),
      ),
      manualOverride: $ZonesTable.$convertermanualOverride.fromJson(
        serializer.fromJson<String>(json['manualOverride']),
      ),
      pumpState: $ZonesTable.$converterpumpState.fromJson(
        serializer.fromJson<String>(json['pumpState']),
      ),
      valveState: $ZonesTable.$convertervalveState.fromJson(
        serializer.fromJson<String>(json['valveState']),
      ),
      valveNote: serializer.fromJson<String>(json['valveNote']),
      ecStatus: serializer.fromJson<String>(json['ecStatus']),
      lastEc: serializer.fromJson<double>(json['lastEc']),
      lastMoisture: serializer.fromJson<int>(json['lastMoisture']),
      lastReadingAt: serializer.fromJson<DateTime>(json['lastReadingAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'moistureStart': serializer.toJson<int>(moistureStart),
      'moistureStop': serializer.toJson<int>(moistureStop),
      'isHealthy': serializer.toJson<bool>(isHealthy),
      'autoPolicy': serializer.toJson<String>(
        $ZonesTable.$converterautoPolicy.toJson(autoPolicy),
      ),
      'manualOverride': serializer.toJson<String>(
        $ZonesTable.$convertermanualOverride.toJson(manualOverride),
      ),
      'pumpState': serializer.toJson<String>(
        $ZonesTable.$converterpumpState.toJson(pumpState),
      ),
      'valveState': serializer.toJson<String>(
        $ZonesTable.$convertervalveState.toJson(valveState),
      ),
      'valveNote': serializer.toJson<String>(valveNote),
      'ecStatus': serializer.toJson<String>(ecStatus),
      'lastEc': serializer.toJson<double>(lastEc),
      'lastMoisture': serializer.toJson<int>(lastMoisture),
      'lastReadingAt': serializer.toJson<DateTime>(lastReadingAt),
    };
  }

  Zone copyWith({
    String? id,
    String? displayName,
    int? moistureStart,
    int? moistureStop,
    bool? isHealthy,
    AutoPolicy? autoPolicy,
    ManualOverride? manualOverride,
    PumpState? pumpState,
    ValveState? valveState,
    String? valveNote,
    String? ecStatus,
    double? lastEc,
    int? lastMoisture,
    DateTime? lastReadingAt,
  }) => Zone(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    moistureStart: moistureStart ?? this.moistureStart,
    moistureStop: moistureStop ?? this.moistureStop,
    isHealthy: isHealthy ?? this.isHealthy,
    autoPolicy: autoPolicy ?? this.autoPolicy,
    manualOverride: manualOverride ?? this.manualOverride,
    pumpState: pumpState ?? this.pumpState,
    valveState: valveState ?? this.valveState,
    valveNote: valveNote ?? this.valveNote,
    ecStatus: ecStatus ?? this.ecStatus,
    lastEc: lastEc ?? this.lastEc,
    lastMoisture: lastMoisture ?? this.lastMoisture,
    lastReadingAt: lastReadingAt ?? this.lastReadingAt,
  );
  Zone copyWithCompanion(ZonesCompanion data) {
    return Zone(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      moistureStart: data.moistureStart.present
          ? data.moistureStart.value
          : this.moistureStart,
      moistureStop: data.moistureStop.present
          ? data.moistureStop.value
          : this.moistureStop,
      isHealthy: data.isHealthy.present ? data.isHealthy.value : this.isHealthy,
      autoPolicy: data.autoPolicy.present
          ? data.autoPolicy.value
          : this.autoPolicy,
      manualOverride: data.manualOverride.present
          ? data.manualOverride.value
          : this.manualOverride,
      pumpState: data.pumpState.present ? data.pumpState.value : this.pumpState,
      valveState: data.valveState.present
          ? data.valveState.value
          : this.valveState,
      valveNote: data.valveNote.present ? data.valveNote.value : this.valveNote,
      ecStatus: data.ecStatus.present ? data.ecStatus.value : this.ecStatus,
      lastEc: data.lastEc.present ? data.lastEc.value : this.lastEc,
      lastMoisture: data.lastMoisture.present
          ? data.lastMoisture.value
          : this.lastMoisture,
      lastReadingAt: data.lastReadingAt.present
          ? data.lastReadingAt.value
          : this.lastReadingAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Zone(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('moistureStart: $moistureStart, ')
          ..write('moistureStop: $moistureStop, ')
          ..write('isHealthy: $isHealthy, ')
          ..write('autoPolicy: $autoPolicy, ')
          ..write('manualOverride: $manualOverride, ')
          ..write('pumpState: $pumpState, ')
          ..write('valveState: $valveState, ')
          ..write('valveNote: $valveNote, ')
          ..write('ecStatus: $ecStatus, ')
          ..write('lastEc: $lastEc, ')
          ..write('lastMoisture: $lastMoisture, ')
          ..write('lastReadingAt: $lastReadingAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    moistureStart,
    moistureStop,
    isHealthy,
    autoPolicy,
    manualOverride,
    pumpState,
    valveState,
    valveNote,
    ecStatus,
    lastEc,
    lastMoisture,
    lastReadingAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Zone &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.moistureStart == this.moistureStart &&
          other.moistureStop == this.moistureStop &&
          other.isHealthy == this.isHealthy &&
          other.autoPolicy == this.autoPolicy &&
          other.manualOverride == this.manualOverride &&
          other.pumpState == this.pumpState &&
          other.valveState == this.valveState &&
          other.valveNote == this.valveNote &&
          other.ecStatus == this.ecStatus &&
          other.lastEc == this.lastEc &&
          other.lastMoisture == this.lastMoisture &&
          other.lastReadingAt == this.lastReadingAt);
}

class ZonesCompanion extends UpdateCompanion<Zone> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<int> moistureStart;
  final Value<int> moistureStop;
  final Value<bool> isHealthy;
  final Value<AutoPolicy> autoPolicy;
  final Value<ManualOverride> manualOverride;
  final Value<PumpState> pumpState;
  final Value<ValveState> valveState;
  final Value<String> valveNote;
  final Value<String> ecStatus;
  final Value<double> lastEc;
  final Value<int> lastMoisture;
  final Value<DateTime> lastReadingAt;
  final Value<int> rowid;
  const ZonesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.moistureStart = const Value.absent(),
    this.moistureStop = const Value.absent(),
    this.isHealthy = const Value.absent(),
    this.autoPolicy = const Value.absent(),
    this.manualOverride = const Value.absent(),
    this.pumpState = const Value.absent(),
    this.valveState = const Value.absent(),
    this.valveNote = const Value.absent(),
    this.ecStatus = const Value.absent(),
    this.lastEc = const Value.absent(),
    this.lastMoisture = const Value.absent(),
    this.lastReadingAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ZonesCompanion.insert({
    required String id,
    required String displayName,
    required int moistureStart,
    required int moistureStop,
    required bool isHealthy,
    required AutoPolicy autoPolicy,
    required ManualOverride manualOverride,
    required PumpState pumpState,
    required ValveState valveState,
    required String valveNote,
    required String ecStatus,
    required double lastEc,
    required int lastMoisture,
    required DateTime lastReadingAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       displayName = Value(displayName),
       moistureStart = Value(moistureStart),
       moistureStop = Value(moistureStop),
       isHealthy = Value(isHealthy),
       autoPolicy = Value(autoPolicy),
       manualOverride = Value(manualOverride),
       pumpState = Value(pumpState),
       valveState = Value(valveState),
       valveNote = Value(valveNote),
       ecStatus = Value(ecStatus),
       lastEc = Value(lastEc),
       lastMoisture = Value(lastMoisture),
       lastReadingAt = Value(lastReadingAt);
  static Insertable<Zone> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<int>? moistureStart,
    Expression<int>? moistureStop,
    Expression<bool>? isHealthy,
    Expression<String>? autoPolicy,
    Expression<String>? manualOverride,
    Expression<String>? pumpState,
    Expression<String>? valveState,
    Expression<String>? valveNote,
    Expression<String>? ecStatus,
    Expression<double>? lastEc,
    Expression<int>? lastMoisture,
    Expression<DateTime>? lastReadingAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (moistureStart != null) 'moisture_start': moistureStart,
      if (moistureStop != null) 'moisture_stop': moistureStop,
      if (isHealthy != null) 'is_healthy': isHealthy,
      if (autoPolicy != null) 'auto_policy': autoPolicy,
      if (manualOverride != null) 'manual_override': manualOverride,
      if (pumpState != null) 'pump_state': pumpState,
      if (valveState != null) 'valve_state': valveState,
      if (valveNote != null) 'valve_note': valveNote,
      if (ecStatus != null) 'ec_status': ecStatus,
      if (lastEc != null) 'last_ec': lastEc,
      if (lastMoisture != null) 'last_moisture': lastMoisture,
      if (lastReadingAt != null) 'last_reading_at': lastReadingAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ZonesCompanion copyWith({
    Value<String>? id,
    Value<String>? displayName,
    Value<int>? moistureStart,
    Value<int>? moistureStop,
    Value<bool>? isHealthy,
    Value<AutoPolicy>? autoPolicy,
    Value<ManualOverride>? manualOverride,
    Value<PumpState>? pumpState,
    Value<ValveState>? valveState,
    Value<String>? valveNote,
    Value<String>? ecStatus,
    Value<double>? lastEc,
    Value<int>? lastMoisture,
    Value<DateTime>? lastReadingAt,
    Value<int>? rowid,
  }) {
    return ZonesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      moistureStart: moistureStart ?? this.moistureStart,
      moistureStop: moistureStop ?? this.moistureStop,
      isHealthy: isHealthy ?? this.isHealthy,
      autoPolicy: autoPolicy ?? this.autoPolicy,
      manualOverride: manualOverride ?? this.manualOverride,
      pumpState: pumpState ?? this.pumpState,
      valveState: valveState ?? this.valveState,
      valveNote: valveNote ?? this.valveNote,
      ecStatus: ecStatus ?? this.ecStatus,
      lastEc: lastEc ?? this.lastEc,
      lastMoisture: lastMoisture ?? this.lastMoisture,
      lastReadingAt: lastReadingAt ?? this.lastReadingAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (moistureStart.present) {
      map['moisture_start'] = Variable<int>(moistureStart.value);
    }
    if (moistureStop.present) {
      map['moisture_stop'] = Variable<int>(moistureStop.value);
    }
    if (isHealthy.present) {
      map['is_healthy'] = Variable<bool>(isHealthy.value);
    }
    if (autoPolicy.present) {
      map['auto_policy'] = Variable<String>(
        $ZonesTable.$converterautoPolicy.toSql(autoPolicy.value),
      );
    }
    if (manualOverride.present) {
      map['manual_override'] = Variable<String>(
        $ZonesTable.$convertermanualOverride.toSql(manualOverride.value),
      );
    }
    if (pumpState.present) {
      map['pump_state'] = Variable<String>(
        $ZonesTable.$converterpumpState.toSql(pumpState.value),
      );
    }
    if (valveState.present) {
      map['valve_state'] = Variable<String>(
        $ZonesTable.$convertervalveState.toSql(valveState.value),
      );
    }
    if (valveNote.present) {
      map['valve_note'] = Variable<String>(valveNote.value);
    }
    if (ecStatus.present) {
      map['ec_status'] = Variable<String>(ecStatus.value);
    }
    if (lastEc.present) {
      map['last_ec'] = Variable<double>(lastEc.value);
    }
    if (lastMoisture.present) {
      map['last_moisture'] = Variable<int>(lastMoisture.value);
    }
    if (lastReadingAt.present) {
      map['last_reading_at'] = Variable<DateTime>(lastReadingAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ZonesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('moistureStart: $moistureStart, ')
          ..write('moistureStop: $moistureStop, ')
          ..write('isHealthy: $isHealthy, ')
          ..write('autoPolicy: $autoPolicy, ')
          ..write('manualOverride: $manualOverride, ')
          ..write('pumpState: $pumpState, ')
          ..write('valveState: $valveState, ')
          ..write('valveNote: $valveNote, ')
          ..write('ecStatus: $ecStatus, ')
          ..write('lastEc: $lastEc, ')
          ..write('lastMoisture: $lastMoisture, ')
          ..write('lastReadingAt: $lastReadingAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TelemetryPointsTable extends TelemetryPoints
    with TableInfo<$TelemetryPointsTable, TelemetryPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TelemetryPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _zoneIdMeta = const VerificationMeta('zoneId');
  @override
  late final GeneratedColumn<String> zoneId = GeneratedColumn<String>(
    'zone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sensorTypeMeta = const VerificationMeta(
    'sensorType',
  );
  @override
  late final GeneratedColumn<String> sensorType = GeneratedColumn<String>(
    'sensor_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<String> quality = GeneratedColumn<String>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    zoneId,
    sensorType,
    value,
    unit,
    quality,
    timestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'telemetry_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<TelemetryPoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('zone_id')) {
      context.handle(
        _zoneIdMeta,
        zoneId.isAcceptableOrUnknown(data['zone_id']!, _zoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_zoneIdMeta);
    }
    if (data.containsKey('sensor_type')) {
      context.handle(
        _sensorTypeMeta,
        sensorType.isAcceptableOrUnknown(data['sensor_type']!, _sensorTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sensorTypeMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TelemetryPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TelemetryPoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      zoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_id'],
      )!,
      sensorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sensor_type'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quality'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
    );
  }

  @override
  $TelemetryPointsTable createAlias(String alias) {
    return $TelemetryPointsTable(attachedDatabase, alias);
  }
}

class TelemetryPoint extends DataClass implements Insertable<TelemetryPoint> {
  final int id;
  final String zoneId;
  final String sensorType;
  final double? value;
  final String unit;
  final String quality;
  final DateTime timestamp;
  const TelemetryPoint({
    required this.id,
    required this.zoneId,
    required this.sensorType,
    this.value,
    required this.unit,
    required this.quality,
    required this.timestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['zone_id'] = Variable<String>(zoneId);
    map['sensor_type'] = Variable<String>(sensorType);
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<double>(value);
    }
    map['unit'] = Variable<String>(unit);
    map['quality'] = Variable<String>(quality);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  TelemetryPointsCompanion toCompanion(bool nullToAbsent) {
    return TelemetryPointsCompanion(
      id: Value(id),
      zoneId: Value(zoneId),
      sensorType: Value(sensorType),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
      unit: Value(unit),
      quality: Value(quality),
      timestamp: Value(timestamp),
    );
  }

  factory TelemetryPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TelemetryPoint(
      id: serializer.fromJson<int>(json['id']),
      zoneId: serializer.fromJson<String>(json['zoneId']),
      sensorType: serializer.fromJson<String>(json['sensorType']),
      value: serializer.fromJson<double?>(json['value']),
      unit: serializer.fromJson<String>(json['unit']),
      quality: serializer.fromJson<String>(json['quality']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'zoneId': serializer.toJson<String>(zoneId),
      'sensorType': serializer.toJson<String>(sensorType),
      'value': serializer.toJson<double?>(value),
      'unit': serializer.toJson<String>(unit),
      'quality': serializer.toJson<String>(quality),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  TelemetryPoint copyWith({
    int? id,
    String? zoneId,
    String? sensorType,
    Value<double?> value = const Value.absent(),
    String? unit,
    String? quality,
    DateTime? timestamp,
  }) => TelemetryPoint(
    id: id ?? this.id,
    zoneId: zoneId ?? this.zoneId,
    sensorType: sensorType ?? this.sensorType,
    value: value.present ? value.value : this.value,
    unit: unit ?? this.unit,
    quality: quality ?? this.quality,
    timestamp: timestamp ?? this.timestamp,
  );
  TelemetryPoint copyWithCompanion(TelemetryPointsCompanion data) {
    return TelemetryPoint(
      id: data.id.present ? data.id.value : this.id,
      zoneId: data.zoneId.present ? data.zoneId.value : this.zoneId,
      sensorType: data.sensorType.present
          ? data.sensorType.value
          : this.sensorType,
      value: data.value.present ? data.value.value : this.value,
      unit: data.unit.present ? data.unit.value : this.unit,
      quality: data.quality.present ? data.quality.value : this.quality,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryPoint(')
          ..write('id: $id, ')
          ..write('zoneId: $zoneId, ')
          ..write('sensorType: $sensorType, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('quality: $quality, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, zoneId, sensorType, value, unit, quality, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TelemetryPoint &&
          other.id == this.id &&
          other.zoneId == this.zoneId &&
          other.sensorType == this.sensorType &&
          other.value == this.value &&
          other.unit == this.unit &&
          other.quality == this.quality &&
          other.timestamp == this.timestamp);
}

class TelemetryPointsCompanion extends UpdateCompanion<TelemetryPoint> {
  final Value<int> id;
  final Value<String> zoneId;
  final Value<String> sensorType;
  final Value<double?> value;
  final Value<String> unit;
  final Value<String> quality;
  final Value<DateTime> timestamp;
  const TelemetryPointsCompanion({
    this.id = const Value.absent(),
    this.zoneId = const Value.absent(),
    this.sensorType = const Value.absent(),
    this.value = const Value.absent(),
    this.unit = const Value.absent(),
    this.quality = const Value.absent(),
    this.timestamp = const Value.absent(),
  });
  TelemetryPointsCompanion.insert({
    this.id = const Value.absent(),
    required String zoneId,
    required String sensorType,
    this.value = const Value.absent(),
    required String unit,
    required String quality,
    required DateTime timestamp,
  }) : zoneId = Value(zoneId),
       sensorType = Value(sensorType),
       unit = Value(unit),
       quality = Value(quality),
       timestamp = Value(timestamp);
  static Insertable<TelemetryPoint> custom({
    Expression<int>? id,
    Expression<String>? zoneId,
    Expression<String>? sensorType,
    Expression<double>? value,
    Expression<String>? unit,
    Expression<String>? quality,
    Expression<DateTime>? timestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (zoneId != null) 'zone_id': zoneId,
      if (sensorType != null) 'sensor_type': sensorType,
      if (value != null) 'value': value,
      if (unit != null) 'unit': unit,
      if (quality != null) 'quality': quality,
      if (timestamp != null) 'timestamp': timestamp,
    });
  }

  TelemetryPointsCompanion copyWith({
    Value<int>? id,
    Value<String>? zoneId,
    Value<String>? sensorType,
    Value<double?>? value,
    Value<String>? unit,
    Value<String>? quality,
    Value<DateTime>? timestamp,
  }) {
    return TelemetryPointsCompanion(
      id: id ?? this.id,
      zoneId: zoneId ?? this.zoneId,
      sensorType: sensorType ?? this.sensorType,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      quality: quality ?? this.quality,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (zoneId.present) {
      map['zone_id'] = Variable<String>(zoneId.value);
    }
    if (sensorType.present) {
      map['sensor_type'] = Variable<String>(sensorType.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (quality.present) {
      map['quality'] = Variable<String>(quality.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryPointsCompanion(')
          ..write('id: $id, ')
          ..write('zoneId: $zoneId, ')
          ..write('sensorType: $sensorType, ')
          ..write('value: $value, ')
          ..write('unit: $unit, ')
          ..write('quality: $quality, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }
}

class $AlertsTable extends Alerts with TableInfo<$AlertsTable, Alert> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zoneIdMeta = const VerificationMeta('zoneId');
  @override
  late final GeneratedColumn<String> zoneId = GeneratedColumn<String>(
    'zone_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _causeMeta = const VerificationMeta('cause');
  @override
  late final GeneratedColumn<String> cause = GeneratedColumn<String>(
    'cause',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _suggestedActionMeta = const VerificationMeta(
    'suggestedAction',
  );
  @override
  late final GeneratedColumn<String> suggestedAction = GeneratedColumn<String>(
    'suggested_action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSeenAtMeta = const VerificationMeta(
    'lastSeenAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
    'last_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatCountMeta = const VerificationMeta(
    'repeatCount',
  );
  @override
  late final GeneratedColumn<int> repeatCount = GeneratedColumn<int>(
    'repeat_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolveStatusMeta = const VerificationMeta(
    'resolveStatus',
  );
  @override
  late final GeneratedColumn<String> resolveStatus = GeneratedColumn<String>(
    'resolve_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    severity,
    zoneId,
    title,
    description,
    cause,
    suggestedAction,
    createdAt,
    lastSeenAt,
    repeatCount,
    reviewStatus,
    resolveStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alerts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Alert> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('zone_id')) {
      context.handle(
        _zoneIdMeta,
        zoneId.isAcceptableOrUnknown(data['zone_id']!, _zoneIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('cause')) {
      context.handle(
        _causeMeta,
        cause.isAcceptableOrUnknown(data['cause']!, _causeMeta),
      );
    }
    if (data.containsKey('suggested_action')) {
      context.handle(
        _suggestedActionMeta,
        suggestedAction.isAcceptableOrUnknown(
          data['suggested_action']!,
          _suggestedActionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_suggestedActionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
        _lastSeenAtMeta,
        lastSeenAt.isAcceptableOrUnknown(
          data['last_seen_at']!,
          _lastSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    if (data.containsKey('repeat_count')) {
      context.handle(
        _repeatCountMeta,
        repeatCount.isAcceptableOrUnknown(
          data['repeat_count']!,
          _repeatCountMeta,
        ),
      );
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reviewStatusMeta);
    }
    if (data.containsKey('resolve_status')) {
      context.handle(
        _resolveStatusMeta,
        resolveStatus.isAcceptableOrUnknown(
          data['resolve_status']!,
          _resolveStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resolveStatusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Alert map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Alert(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      zoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      cause: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cause'],
      ),
      suggestedAction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}suggested_action'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_seen_at'],
      )!,
      repeatCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_count'],
      )!,
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      )!,
      resolveStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolve_status'],
      )!,
    );
  }

  @override
  $AlertsTable createAlias(String alias) {
    return $AlertsTable(attachedDatabase, alias);
  }
}

class Alert extends DataClass implements Insertable<Alert> {
  final String id;
  final String code;
  final String severity;
  final String? zoneId;
  final String title;
  final String description;
  final String? cause;
  final String suggestedAction;
  final DateTime createdAt;
  final DateTime lastSeenAt;
  final int repeatCount;
  final String reviewStatus;
  final String resolveStatus;
  const Alert({
    required this.id,
    required this.code,
    required this.severity,
    this.zoneId,
    required this.title,
    required this.description,
    this.cause,
    required this.suggestedAction,
    required this.createdAt,
    required this.lastSeenAt,
    required this.repeatCount,
    required this.reviewStatus,
    required this.resolveStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['severity'] = Variable<String>(severity);
    if (!nullToAbsent || zoneId != null) {
      map['zone_id'] = Variable<String>(zoneId);
    }
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || cause != null) {
      map['cause'] = Variable<String>(cause);
    }
    map['suggested_action'] = Variable<String>(suggestedAction);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    map['repeat_count'] = Variable<int>(repeatCount);
    map['review_status'] = Variable<String>(reviewStatus);
    map['resolve_status'] = Variable<String>(resolveStatus);
    return map;
  }

  AlertsCompanion toCompanion(bool nullToAbsent) {
    return AlertsCompanion(
      id: Value(id),
      code: Value(code),
      severity: Value(severity),
      zoneId: zoneId == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneId),
      title: Value(title),
      description: Value(description),
      cause: cause == null && nullToAbsent
          ? const Value.absent()
          : Value(cause),
      suggestedAction: Value(suggestedAction),
      createdAt: Value(createdAt),
      lastSeenAt: Value(lastSeenAt),
      repeatCount: Value(repeatCount),
      reviewStatus: Value(reviewStatus),
      resolveStatus: Value(resolveStatus),
    );
  }

  factory Alert.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Alert(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      severity: serializer.fromJson<String>(json['severity']),
      zoneId: serializer.fromJson<String?>(json['zoneId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      cause: serializer.fromJson<String?>(json['cause']),
      suggestedAction: serializer.fromJson<String>(json['suggestedAction']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastSeenAt: serializer.fromJson<DateTime>(json['lastSeenAt']),
      repeatCount: serializer.fromJson<int>(json['repeatCount']),
      reviewStatus: serializer.fromJson<String>(json['reviewStatus']),
      resolveStatus: serializer.fromJson<String>(json['resolveStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'severity': serializer.toJson<String>(severity),
      'zoneId': serializer.toJson<String?>(zoneId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'cause': serializer.toJson<String?>(cause),
      'suggestedAction': serializer.toJson<String>(suggestedAction),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastSeenAt': serializer.toJson<DateTime>(lastSeenAt),
      'repeatCount': serializer.toJson<int>(repeatCount),
      'reviewStatus': serializer.toJson<String>(reviewStatus),
      'resolveStatus': serializer.toJson<String>(resolveStatus),
    };
  }

  Alert copyWith({
    String? id,
    String? code,
    String? severity,
    Value<String?> zoneId = const Value.absent(),
    String? title,
    String? description,
    Value<String?> cause = const Value.absent(),
    String? suggestedAction,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    int? repeatCount,
    String? reviewStatus,
    String? resolveStatus,
  }) => Alert(
    id: id ?? this.id,
    code: code ?? this.code,
    severity: severity ?? this.severity,
    zoneId: zoneId.present ? zoneId.value : this.zoneId,
    title: title ?? this.title,
    description: description ?? this.description,
    cause: cause.present ? cause.value : this.cause,
    suggestedAction: suggestedAction ?? this.suggestedAction,
    createdAt: createdAt ?? this.createdAt,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    repeatCount: repeatCount ?? this.repeatCount,
    reviewStatus: reviewStatus ?? this.reviewStatus,
    resolveStatus: resolveStatus ?? this.resolveStatus,
  );
  Alert copyWithCompanion(AlertsCompanion data) {
    return Alert(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      severity: data.severity.present ? data.severity.value : this.severity,
      zoneId: data.zoneId.present ? data.zoneId.value : this.zoneId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      cause: data.cause.present ? data.cause.value : this.cause,
      suggestedAction: data.suggestedAction.present
          ? data.suggestedAction.value
          : this.suggestedAction,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastSeenAt: data.lastSeenAt.present
          ? data.lastSeenAt.value
          : this.lastSeenAt,
      repeatCount: data.repeatCount.present
          ? data.repeatCount.value
          : this.repeatCount,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      resolveStatus: data.resolveStatus.present
          ? data.resolveStatus.value
          : this.resolveStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Alert(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('severity: $severity, ')
          ..write('zoneId: $zoneId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('cause: $cause, ')
          ..write('suggestedAction: $suggestedAction, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('repeatCount: $repeatCount, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('resolveStatus: $resolveStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    severity,
    zoneId,
    title,
    description,
    cause,
    suggestedAction,
    createdAt,
    lastSeenAt,
    repeatCount,
    reviewStatus,
    resolveStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Alert &&
          other.id == this.id &&
          other.code == this.code &&
          other.severity == this.severity &&
          other.zoneId == this.zoneId &&
          other.title == this.title &&
          other.description == this.description &&
          other.cause == this.cause &&
          other.suggestedAction == this.suggestedAction &&
          other.createdAt == this.createdAt &&
          other.lastSeenAt == this.lastSeenAt &&
          other.repeatCount == this.repeatCount &&
          other.reviewStatus == this.reviewStatus &&
          other.resolveStatus == this.resolveStatus);
}

class AlertsCompanion extends UpdateCompanion<Alert> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> severity;
  final Value<String?> zoneId;
  final Value<String> title;
  final Value<String> description;
  final Value<String?> cause;
  final Value<String> suggestedAction;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastSeenAt;
  final Value<int> repeatCount;
  final Value<String> reviewStatus;
  final Value<String> resolveStatus;
  final Value<int> rowid;
  const AlertsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.severity = const Value.absent(),
    this.zoneId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.cause = const Value.absent(),
    this.suggestedAction = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.repeatCount = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.resolveStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlertsCompanion.insert({
    required String id,
    required String code,
    required String severity,
    this.zoneId = const Value.absent(),
    required String title,
    required String description,
    this.cause = const Value.absent(),
    required String suggestedAction,
    required DateTime createdAt,
    required DateTime lastSeenAt,
    this.repeatCount = const Value.absent(),
    required String reviewStatus,
    required String resolveStatus,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       severity = Value(severity),
       title = Value(title),
       description = Value(description),
       suggestedAction = Value(suggestedAction),
       createdAt = Value(createdAt),
       lastSeenAt = Value(lastSeenAt),
       reviewStatus = Value(reviewStatus),
       resolveStatus = Value(resolveStatus);
  static Insertable<Alert> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? severity,
    Expression<String>? zoneId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? cause,
    Expression<String>? suggestedAction,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastSeenAt,
    Expression<int>? repeatCount,
    Expression<String>? reviewStatus,
    Expression<String>? resolveStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (severity != null) 'severity': severity,
      if (zoneId != null) 'zone_id': zoneId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (cause != null) 'cause': cause,
      if (suggestedAction != null) 'suggested_action': suggestedAction,
      if (createdAt != null) 'created_at': createdAt,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
      if (repeatCount != null) 'repeat_count': repeatCount,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (resolveStatus != null) 'resolve_status': resolveStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlertsCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? severity,
    Value<String?>? zoneId,
    Value<String>? title,
    Value<String>? description,
    Value<String?>? cause,
    Value<String>? suggestedAction,
    Value<DateTime>? createdAt,
    Value<DateTime>? lastSeenAt,
    Value<int>? repeatCount,
    Value<String>? reviewStatus,
    Value<String>? resolveStatus,
    Value<int>? rowid,
  }) {
    return AlertsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      severity: severity ?? this.severity,
      zoneId: zoneId ?? this.zoneId,
      title: title ?? this.title,
      description: description ?? this.description,
      cause: cause ?? this.cause,
      suggestedAction: suggestedAction ?? this.suggestedAction,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      repeatCount: repeatCount ?? this.repeatCount,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      resolveStatus: resolveStatus ?? this.resolveStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (zoneId.present) {
      map['zone_id'] = Variable<String>(zoneId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (cause.present) {
      map['cause'] = Variable<String>(cause.value);
    }
    if (suggestedAction.present) {
      map['suggested_action'] = Variable<String>(suggestedAction.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    if (repeatCount.present) {
      map['repeat_count'] = Variable<int>(repeatCount.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    if (resolveStatus.present) {
      map['resolve_status'] = Variable<String>(resolveStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('severity: $severity, ')
          ..write('zoneId: $zoneId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('cause: $cause, ')
          ..write('suggestedAction: $suggestedAction, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('repeatCount: $repeatCount, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('resolveStatus: $resolveStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CommandsTable extends Commands with TableInfo<$CommandsTable, Command> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CommandsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zoneIdMeta = const VerificationMeta('zoneId');
  @override
  late final GeneratedColumn<String> zoneId = GeneratedColumn<String>(
    'zone_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CommandStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CommandStatus>($CommandsTable.$converterstatus);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ackedAtMeta = const VerificationMeta(
    'ackedAt',
  );
  @override
  late final GeneratedColumn<DateTime> ackedAt = GeneratedColumn<DateTime>(
    'acked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    zoneId,
    payloadJson,
    status,
    createdAt,
    expiresAt,
    ackedAt,
    reason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'commands';
  @override
  VerificationContext validateIntegrity(
    Insertable<Command> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('zone_id')) {
      context.handle(
        _zoneIdMeta,
        zoneId.isAcceptableOrUnknown(data['zone_id']!, _zoneIdMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('acked_at')) {
      context.handle(
        _ackedAtMeta,
        ackedAt.isAcceptableOrUnknown(data['acked_at']!, _ackedAtMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Command map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Command(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      zoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone_id'],
      ),
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      status: $CommandsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
      ackedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}acked_at'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
    );
  }

  @override
  $CommandsTable createAlias(String alias) {
    return $CommandsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CommandStatus, String, String> $converterstatus =
      const EnumNameConverter<CommandStatus>(CommandStatus.values);
}

class Command extends DataClass implements Insertable<Command> {
  final String id;
  final String type;
  final String? zoneId;
  final String payloadJson;
  final CommandStatus status;
  final DateTime createdAt;
  final DateTime expiresAt;
  final DateTime? ackedAt;
  final String? reason;
  const Command({
    required this.id,
    required this.type,
    this.zoneId,
    required this.payloadJson,
    required this.status,
    required this.createdAt,
    required this.expiresAt,
    this.ackedAt,
    this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || zoneId != null) {
      map['zone_id'] = Variable<String>(zoneId);
    }
    map['payload_json'] = Variable<String>(payloadJson);
    {
      map['status'] = Variable<String>(
        $CommandsTable.$converterstatus.toSql(status),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    if (!nullToAbsent || ackedAt != null) {
      map['acked_at'] = Variable<DateTime>(ackedAt);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  CommandsCompanion toCompanion(bool nullToAbsent) {
    return CommandsCompanion(
      id: Value(id),
      type: Value(type),
      zoneId: zoneId == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneId),
      payloadJson: Value(payloadJson),
      status: Value(status),
      createdAt: Value(createdAt),
      expiresAt: Value(expiresAt),
      ackedAt: ackedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(ackedAt),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
    );
  }

  factory Command.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Command(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      zoneId: serializer.fromJson<String?>(json['zoneId']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      status: $CommandsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
      ackedAt: serializer.fromJson<DateTime?>(json['ackedAt']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'zoneId': serializer.toJson<String?>(zoneId),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'status': serializer.toJson<String>(
        $CommandsTable.$converterstatus.toJson(status),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
      'ackedAt': serializer.toJson<DateTime?>(ackedAt),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  Command copyWith({
    String? id,
    String? type,
    Value<String?> zoneId = const Value.absent(),
    String? payloadJson,
    CommandStatus? status,
    DateTime? createdAt,
    DateTime? expiresAt,
    Value<DateTime?> ackedAt = const Value.absent(),
    Value<String?> reason = const Value.absent(),
  }) => Command(
    id: id ?? this.id,
    type: type ?? this.type,
    zoneId: zoneId.present ? zoneId.value : this.zoneId,
    payloadJson: payloadJson ?? this.payloadJson,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    expiresAt: expiresAt ?? this.expiresAt,
    ackedAt: ackedAt.present ? ackedAt.value : this.ackedAt,
    reason: reason.present ? reason.value : this.reason,
  );
  Command copyWithCompanion(CommandsCompanion data) {
    return Command(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      zoneId: data.zoneId.present ? data.zoneId.value : this.zoneId,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      ackedAt: data.ackedAt.present ? data.ackedAt.value : this.ackedAt,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Command(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('zoneId: $zoneId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('ackedAt: $ackedAt, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    zoneId,
    payloadJson,
    status,
    createdAt,
    expiresAt,
    ackedAt,
    reason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Command &&
          other.id == this.id &&
          other.type == this.type &&
          other.zoneId == this.zoneId &&
          other.payloadJson == this.payloadJson &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.expiresAt == this.expiresAt &&
          other.ackedAt == this.ackedAt &&
          other.reason == this.reason);
}

class CommandsCompanion extends UpdateCompanion<Command> {
  final Value<String> id;
  final Value<String> type;
  final Value<String?> zoneId;
  final Value<String> payloadJson;
  final Value<CommandStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> expiresAt;
  final Value<DateTime?> ackedAt;
  final Value<String?> reason;
  final Value<int> rowid;
  const CommandsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.zoneId = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.ackedAt = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CommandsCompanion.insert({
    required String id,
    required String type,
    this.zoneId = const Value.absent(),
    required String payloadJson,
    required CommandStatus status,
    required DateTime createdAt,
    required DateTime expiresAt,
    this.ackedAt = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       payloadJson = Value(payloadJson),
       status = Value(status),
       createdAt = Value(createdAt),
       expiresAt = Value(expiresAt);
  static Insertable<Command> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? zoneId,
    Expression<String>? payloadJson,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? expiresAt,
    Expression<DateTime>? ackedAt,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (zoneId != null) 'zone_id': zoneId,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (ackedAt != null) 'acked_at': ackedAt,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CommandsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String?>? zoneId,
    Value<String>? payloadJson,
    Value<CommandStatus>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? expiresAt,
    Value<DateTime?>? ackedAt,
    Value<String?>? reason,
    Value<int>? rowid,
  }) {
    return CommandsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      zoneId: zoneId ?? this.zoneId,
      payloadJson: payloadJson ?? this.payloadJson,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      ackedAt: ackedAt ?? this.ackedAt,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (zoneId.present) {
      map['zone_id'] = Variable<String>(zoneId.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $CommandsTable.$converterstatus.toSql(status.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (ackedAt.present) {
      map['acked_at'] = Variable<DateTime>(ackedAt.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CommandsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('zoneId: $zoneId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('ackedAt: $ackedAt, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  late final $ZonesTable zones = $ZonesTable(this);
  late final $TelemetryPointsTable telemetryPoints = $TelemetryPointsTable(
    this,
  );
  late final $AlertsTable alerts = $AlertsTable(this);
  late final $CommandsTable commands = $CommandsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appMeta,
    zones,
    telemetryPoints,
    alerts,
    commands,
  ];
}

typedef $$AppMetaTableCreateCompanionBuilder =
    AppMetaCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppMetaTableUpdateCompanionBuilder =
    AppMetaCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppMetaTable,
          AppMetaData,
          $$AppMetaTableFilterComposer,
          $$AppMetaTableOrderingComposer,
          $$AppMetaTableAnnotationComposer,
          $$AppMetaTableCreateCompanionBuilder,
          $$AppMetaTableUpdateCompanionBuilder,
          (
            AppMetaData,
            BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>,
          ),
          AppMetaData,
          PrefetchHooks Function()
        > {
  $$AppMetaTableTableManager(_$AppDatabase db, $AppMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) =>
                  AppMetaCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppMetaTable,
      AppMetaData,
      $$AppMetaTableFilterComposer,
      $$AppMetaTableOrderingComposer,
      $$AppMetaTableAnnotationComposer,
      $$AppMetaTableCreateCompanionBuilder,
      $$AppMetaTableUpdateCompanionBuilder,
      (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
      AppMetaData,
      PrefetchHooks Function()
    >;
typedef $$ZonesTableCreateCompanionBuilder =
    ZonesCompanion Function({
      required String id,
      required String displayName,
      required int moistureStart,
      required int moistureStop,
      required bool isHealthy,
      required AutoPolicy autoPolicy,
      required ManualOverride manualOverride,
      required PumpState pumpState,
      required ValveState valveState,
      required String valveNote,
      required String ecStatus,
      required double lastEc,
      required int lastMoisture,
      required DateTime lastReadingAt,
      Value<int> rowid,
    });
typedef $$ZonesTableUpdateCompanionBuilder =
    ZonesCompanion Function({
      Value<String> id,
      Value<String> displayName,
      Value<int> moistureStart,
      Value<int> moistureStop,
      Value<bool> isHealthy,
      Value<AutoPolicy> autoPolicy,
      Value<ManualOverride> manualOverride,
      Value<PumpState> pumpState,
      Value<ValveState> valveState,
      Value<String> valveNote,
      Value<String> ecStatus,
      Value<double> lastEc,
      Value<int> lastMoisture,
      Value<DateTime> lastReadingAt,
      Value<int> rowid,
    });

class $$ZonesTableFilterComposer extends Composer<_$AppDatabase, $ZonesTable> {
  $$ZonesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moistureStart => $composableBuilder(
    column: $table.moistureStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moistureStop => $composableBuilder(
    column: $table.moistureStop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHealthy => $composableBuilder(
    column: $table.isHealthy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AutoPolicy, AutoPolicy, String>
  get autoPolicy => $composableBuilder(
    column: $table.autoPolicy,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ManualOverride, ManualOverride, String>
  get manualOverride => $composableBuilder(
    column: $table.manualOverride,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<PumpState, PumpState, String> get pumpState =>
      $composableBuilder(
        column: $table.pumpState,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ValveState, ValveState, String>
  get valveState => $composableBuilder(
    column: $table.valveState,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get valveNote => $composableBuilder(
    column: $table.valveNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ecStatus => $composableBuilder(
    column: $table.ecStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastEc => $composableBuilder(
    column: $table.lastEc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMoisture => $composableBuilder(
    column: $table.lastMoisture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReadingAt => $composableBuilder(
    column: $table.lastReadingAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ZonesTableOrderingComposer
    extends Composer<_$AppDatabase, $ZonesTable> {
  $$ZonesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moistureStart => $composableBuilder(
    column: $table.moistureStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moistureStop => $composableBuilder(
    column: $table.moistureStop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHealthy => $composableBuilder(
    column: $table.isHealthy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoPolicy => $composableBuilder(
    column: $table.autoPolicy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manualOverride => $composableBuilder(
    column: $table.manualOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pumpState => $composableBuilder(
    column: $table.pumpState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valveState => $composableBuilder(
    column: $table.valveState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valveNote => $composableBuilder(
    column: $table.valveNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ecStatus => $composableBuilder(
    column: $table.ecStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastEc => $composableBuilder(
    column: $table.lastEc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMoisture => $composableBuilder(
    column: $table.lastMoisture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReadingAt => $composableBuilder(
    column: $table.lastReadingAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ZonesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ZonesTable> {
  $$ZonesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get moistureStart => $composableBuilder(
    column: $table.moistureStart,
    builder: (column) => column,
  );

  GeneratedColumn<int> get moistureStop => $composableBuilder(
    column: $table.moistureStop,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isHealthy =>
      $composableBuilder(column: $table.isHealthy, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AutoPolicy, String> get autoPolicy =>
      $composableBuilder(
        column: $table.autoPolicy,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<ManualOverride, String> get manualOverride =>
      $composableBuilder(
        column: $table.manualOverride,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<PumpState, String> get pumpState =>
      $composableBuilder(column: $table.pumpState, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ValveState, String> get valveState =>
      $composableBuilder(
        column: $table.valveState,
        builder: (column) => column,
      );

  GeneratedColumn<String> get valveNote =>
      $composableBuilder(column: $table.valveNote, builder: (column) => column);

  GeneratedColumn<String> get ecStatus =>
      $composableBuilder(column: $table.ecStatus, builder: (column) => column);

  GeneratedColumn<double> get lastEc =>
      $composableBuilder(column: $table.lastEc, builder: (column) => column);

  GeneratedColumn<int> get lastMoisture => $composableBuilder(
    column: $table.lastMoisture,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastReadingAt => $composableBuilder(
    column: $table.lastReadingAt,
    builder: (column) => column,
  );
}

class $$ZonesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ZonesTable,
          Zone,
          $$ZonesTableFilterComposer,
          $$ZonesTableOrderingComposer,
          $$ZonesTableAnnotationComposer,
          $$ZonesTableCreateCompanionBuilder,
          $$ZonesTableUpdateCompanionBuilder,
          (Zone, BaseReferences<_$AppDatabase, $ZonesTable, Zone>),
          Zone,
          PrefetchHooks Function()
        > {
  $$ZonesTableTableManager(_$AppDatabase db, $ZonesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ZonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ZonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ZonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<int> moistureStart = const Value.absent(),
                Value<int> moistureStop = const Value.absent(),
                Value<bool> isHealthy = const Value.absent(),
                Value<AutoPolicy> autoPolicy = const Value.absent(),
                Value<ManualOverride> manualOverride = const Value.absent(),
                Value<PumpState> pumpState = const Value.absent(),
                Value<ValveState> valveState = const Value.absent(),
                Value<String> valveNote = const Value.absent(),
                Value<String> ecStatus = const Value.absent(),
                Value<double> lastEc = const Value.absent(),
                Value<int> lastMoisture = const Value.absent(),
                Value<DateTime> lastReadingAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ZonesCompanion(
                id: id,
                displayName: displayName,
                moistureStart: moistureStart,
                moistureStop: moistureStop,
                isHealthy: isHealthy,
                autoPolicy: autoPolicy,
                manualOverride: manualOverride,
                pumpState: pumpState,
                valveState: valveState,
                valveNote: valveNote,
                ecStatus: ecStatus,
                lastEc: lastEc,
                lastMoisture: lastMoisture,
                lastReadingAt: lastReadingAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String displayName,
                required int moistureStart,
                required int moistureStop,
                required bool isHealthy,
                required AutoPolicy autoPolicy,
                required ManualOverride manualOverride,
                required PumpState pumpState,
                required ValveState valveState,
                required String valveNote,
                required String ecStatus,
                required double lastEc,
                required int lastMoisture,
                required DateTime lastReadingAt,
                Value<int> rowid = const Value.absent(),
              }) => ZonesCompanion.insert(
                id: id,
                displayName: displayName,
                moistureStart: moistureStart,
                moistureStop: moistureStop,
                isHealthy: isHealthy,
                autoPolicy: autoPolicy,
                manualOverride: manualOverride,
                pumpState: pumpState,
                valveState: valveState,
                valveNote: valveNote,
                ecStatus: ecStatus,
                lastEc: lastEc,
                lastMoisture: lastMoisture,
                lastReadingAt: lastReadingAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ZonesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ZonesTable,
      Zone,
      $$ZonesTableFilterComposer,
      $$ZonesTableOrderingComposer,
      $$ZonesTableAnnotationComposer,
      $$ZonesTableCreateCompanionBuilder,
      $$ZonesTableUpdateCompanionBuilder,
      (Zone, BaseReferences<_$AppDatabase, $ZonesTable, Zone>),
      Zone,
      PrefetchHooks Function()
    >;
typedef $$TelemetryPointsTableCreateCompanionBuilder =
    TelemetryPointsCompanion Function({
      Value<int> id,
      required String zoneId,
      required String sensorType,
      Value<double?> value,
      required String unit,
      required String quality,
      required DateTime timestamp,
    });
typedef $$TelemetryPointsTableUpdateCompanionBuilder =
    TelemetryPointsCompanion Function({
      Value<int> id,
      Value<String> zoneId,
      Value<String> sensorType,
      Value<double?> value,
      Value<String> unit,
      Value<String> quality,
      Value<DateTime> timestamp,
    });

class $$TelemetryPointsTableFilterComposer
    extends Composer<_$AppDatabase, $TelemetryPointsTable> {
  $$TelemetryPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneId => $composableBuilder(
    column: $table.zoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TelemetryPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $TelemetryPointsTable> {
  $$TelemetryPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneId => $composableBuilder(
    column: $table.zoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TelemetryPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TelemetryPointsTable> {
  $$TelemetryPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get zoneId =>
      $composableBuilder(column: $table.zoneId, builder: (column) => column);

  GeneratedColumn<String> get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);
}

class $$TelemetryPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TelemetryPointsTable,
          TelemetryPoint,
          $$TelemetryPointsTableFilterComposer,
          $$TelemetryPointsTableOrderingComposer,
          $$TelemetryPointsTableAnnotationComposer,
          $$TelemetryPointsTableCreateCompanionBuilder,
          $$TelemetryPointsTableUpdateCompanionBuilder,
          (
            TelemetryPoint,
            BaseReferences<
              _$AppDatabase,
              $TelemetryPointsTable,
              TelemetryPoint
            >,
          ),
          TelemetryPoint,
          PrefetchHooks Function()
        > {
  $$TelemetryPointsTableTableManager(
    _$AppDatabase db,
    $TelemetryPointsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TelemetryPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TelemetryPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TelemetryPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> zoneId = const Value.absent(),
                Value<String> sensorType = const Value.absent(),
                Value<double?> value = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> quality = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
              }) => TelemetryPointsCompanion(
                id: id,
                zoneId: zoneId,
                sensorType: sensorType,
                value: value,
                unit: unit,
                quality: quality,
                timestamp: timestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String zoneId,
                required String sensorType,
                Value<double?> value = const Value.absent(),
                required String unit,
                required String quality,
                required DateTime timestamp,
              }) => TelemetryPointsCompanion.insert(
                id: id,
                zoneId: zoneId,
                sensorType: sensorType,
                value: value,
                unit: unit,
                quality: quality,
                timestamp: timestamp,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TelemetryPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TelemetryPointsTable,
      TelemetryPoint,
      $$TelemetryPointsTableFilterComposer,
      $$TelemetryPointsTableOrderingComposer,
      $$TelemetryPointsTableAnnotationComposer,
      $$TelemetryPointsTableCreateCompanionBuilder,
      $$TelemetryPointsTableUpdateCompanionBuilder,
      (
        TelemetryPoint,
        BaseReferences<_$AppDatabase, $TelemetryPointsTable, TelemetryPoint>,
      ),
      TelemetryPoint,
      PrefetchHooks Function()
    >;
typedef $$AlertsTableCreateCompanionBuilder =
    AlertsCompanion Function({
      required String id,
      required String code,
      required String severity,
      Value<String?> zoneId,
      required String title,
      required String description,
      Value<String?> cause,
      required String suggestedAction,
      required DateTime createdAt,
      required DateTime lastSeenAt,
      Value<int> repeatCount,
      required String reviewStatus,
      required String resolveStatus,
      Value<int> rowid,
    });
typedef $$AlertsTableUpdateCompanionBuilder =
    AlertsCompanion Function({
      Value<String> id,
      Value<String> code,
      Value<String> severity,
      Value<String?> zoneId,
      Value<String> title,
      Value<String> description,
      Value<String?> cause,
      Value<String> suggestedAction,
      Value<DateTime> createdAt,
      Value<DateTime> lastSeenAt,
      Value<int> repeatCount,
      Value<String> reviewStatus,
      Value<String> resolveStatus,
      Value<int> rowid,
    });

class $$AlertsTableFilterComposer
    extends Composer<_$AppDatabase, $AlertsTable> {
  $$AlertsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneId => $composableBuilder(
    column: $table.zoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cause => $composableBuilder(
    column: $table.cause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get suggestedAction => $composableBuilder(
    column: $table.suggestedAction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolveStatus => $composableBuilder(
    column: $table.resolveStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlertsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertsTable> {
  $$AlertsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneId => $composableBuilder(
    column: $table.zoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cause => $composableBuilder(
    column: $table.cause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suggestedAction => $composableBuilder(
    column: $table.suggestedAction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolveStatus => $composableBuilder(
    column: $table.resolveStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlertsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertsTable> {
  $$AlertsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get zoneId =>
      $composableBuilder(column: $table.zoneId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cause =>
      $composableBuilder(column: $table.cause, builder: (column) => column);

  GeneratedColumn<String> get suggestedAction => $composableBuilder(
    column: $table.suggestedAction,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resolveStatus => $composableBuilder(
    column: $table.resolveStatus,
    builder: (column) => column,
  );
}

class $$AlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertsTable,
          Alert,
          $$AlertsTableFilterComposer,
          $$AlertsTableOrderingComposer,
          $$AlertsTableAnnotationComposer,
          $$AlertsTableCreateCompanionBuilder,
          $$AlertsTableUpdateCompanionBuilder,
          (Alert, BaseReferences<_$AppDatabase, $AlertsTable, Alert>),
          Alert,
          PrefetchHooks Function()
        > {
  $$AlertsTableTableManager(_$AppDatabase db, $AlertsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String?> zoneId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> cause = const Value.absent(),
                Value<String> suggestedAction = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastSeenAt = const Value.absent(),
                Value<int> repeatCount = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
                Value<String> resolveStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertsCompanion(
                id: id,
                code: code,
                severity: severity,
                zoneId: zoneId,
                title: title,
                description: description,
                cause: cause,
                suggestedAction: suggestedAction,
                createdAt: createdAt,
                lastSeenAt: lastSeenAt,
                repeatCount: repeatCount,
                reviewStatus: reviewStatus,
                resolveStatus: resolveStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String severity,
                Value<String?> zoneId = const Value.absent(),
                required String title,
                required String description,
                Value<String?> cause = const Value.absent(),
                required String suggestedAction,
                required DateTime createdAt,
                required DateTime lastSeenAt,
                Value<int> repeatCount = const Value.absent(),
                required String reviewStatus,
                required String resolveStatus,
                Value<int> rowid = const Value.absent(),
              }) => AlertsCompanion.insert(
                id: id,
                code: code,
                severity: severity,
                zoneId: zoneId,
                title: title,
                description: description,
                cause: cause,
                suggestedAction: suggestedAction,
                createdAt: createdAt,
                lastSeenAt: lastSeenAt,
                repeatCount: repeatCount,
                reviewStatus: reviewStatus,
                resolveStatus: resolveStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertsTable,
      Alert,
      $$AlertsTableFilterComposer,
      $$AlertsTableOrderingComposer,
      $$AlertsTableAnnotationComposer,
      $$AlertsTableCreateCompanionBuilder,
      $$AlertsTableUpdateCompanionBuilder,
      (Alert, BaseReferences<_$AppDatabase, $AlertsTable, Alert>),
      Alert,
      PrefetchHooks Function()
    >;
typedef $$CommandsTableCreateCompanionBuilder =
    CommandsCompanion Function({
      required String id,
      required String type,
      Value<String?> zoneId,
      required String payloadJson,
      required CommandStatus status,
      required DateTime createdAt,
      required DateTime expiresAt,
      Value<DateTime?> ackedAt,
      Value<String?> reason,
      Value<int> rowid,
    });
typedef $$CommandsTableUpdateCompanionBuilder =
    CommandsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String?> zoneId,
      Value<String> payloadJson,
      Value<CommandStatus> status,
      Value<DateTime> createdAt,
      Value<DateTime> expiresAt,
      Value<DateTime?> ackedAt,
      Value<String?> reason,
      Value<int> rowid,
    });

class $$CommandsTableFilterComposer
    extends Composer<_$AppDatabase, $CommandsTable> {
  $$CommandsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneId => $composableBuilder(
    column: $table.zoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CommandStatus, CommandStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ackedAt => $composableBuilder(
    column: $table.ackedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CommandsTableOrderingComposer
    extends Composer<_$AppDatabase, $CommandsTable> {
  $$CommandsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneId => $composableBuilder(
    column: $table.zoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ackedAt => $composableBuilder(
    column: $table.ackedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CommandsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CommandsTable> {
  $$CommandsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get zoneId =>
      $composableBuilder(column: $table.zoneId, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CommandStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<DateTime> get ackedAt =>
      $composableBuilder(column: $table.ackedAt, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);
}

class $$CommandsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CommandsTable,
          Command,
          $$CommandsTableFilterComposer,
          $$CommandsTableOrderingComposer,
          $$CommandsTableAnnotationComposer,
          $$CommandsTableCreateCompanionBuilder,
          $$CommandsTableUpdateCompanionBuilder,
          (Command, BaseReferences<_$AppDatabase, $CommandsTable, Command>),
          Command,
          PrefetchHooks Function()
        > {
  $$CommandsTableTableManager(_$AppDatabase db, $CommandsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CommandsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CommandsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CommandsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> zoneId = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<CommandStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<DateTime?> ackedAt = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommandsCompanion(
                id: id,
                type: type,
                zoneId: zoneId,
                payloadJson: payloadJson,
                status: status,
                createdAt: createdAt,
                expiresAt: expiresAt,
                ackedAt: ackedAt,
                reason: reason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                Value<String?> zoneId = const Value.absent(),
                required String payloadJson,
                required CommandStatus status,
                required DateTime createdAt,
                required DateTime expiresAt,
                Value<DateTime?> ackedAt = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommandsCompanion.insert(
                id: id,
                type: type,
                zoneId: zoneId,
                payloadJson: payloadJson,
                status: status,
                createdAt: createdAt,
                expiresAt: expiresAt,
                ackedAt: ackedAt,
                reason: reason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CommandsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CommandsTable,
      Command,
      $$CommandsTableFilterComposer,
      $$CommandsTableOrderingComposer,
      $$CommandsTableAnnotationComposer,
      $$CommandsTableCreateCompanionBuilder,
      $$CommandsTableUpdateCompanionBuilder,
      (Command, BaseReferences<_$AppDatabase, $CommandsTable, Command>),
      Command,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
  $$ZonesTableTableManager get zones =>
      $$ZonesTableTableManager(_db, _db.zones);
  $$TelemetryPointsTableTableManager get telemetryPoints =>
      $$TelemetryPointsTableTableManager(_db, _db.telemetryPoints);
  $$AlertsTableTableManager get alerts =>
      $$AlertsTableTableManager(_db, _db.alerts);
  $$CommandsTableTableManager get commands =>
      $$CommandsTableTableManager(_db, _db.commands);
}
