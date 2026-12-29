// lib/core/storage/ingestion_service.dart
import 'package:drift/drift.dart';

import '../constants/zone_ids.dart';
import '../errors/app_failure.dart';
import '../result.dart';
import 'daos/telemetry_dao.dart';
import 'database.dart';

/// قراءة واحدة قادمة من طبقة الاتصال (ESP32 أو الخادم).
class IncomingReading {
  final String zoneId;
  final String sensorType;
  final double? value;
  final String unit;
  final String quality;
  final DateTime timestampUtc;

  const IncomingReading({
    required this.zoneId,
    required this.sensorType,
    required this.value,
    required this.unit,
    required this.quality,
    required this.timestampUtc,
  });
}

/// يستقبل قراءات فردية، يتحقق منها (وحدة + حداثة + نوع + مدى القيمة)،
/// ثم يخزّنها في Drift. يُستخدم لاحقاً في المرحلة 5 عند وصول بيانات ESP32.
class IngestionService {
  final AppDatabase _db;
  IngestionService(this._db);

  static const Set<String> _knownSensors = {
    'soil_moisture',
    'ec',
    'flow',
    'tank_level',
    'battery',
    'pump_current',
  };

  static const Set<String> _knownQualities = {'ok', 'suspect', 'missing'};

  static const Duration _maxAge = Duration(days: 30);

  Future<Result<void>> ingest(IncomingReading reading) async {
    // 1) zone id
    if (reading.zoneId != 'farm' && !ZoneIds.all.contains(reading.zoneId)) {
      return Err(ValidationFailure(
        'معرّف منطقة غير معروف: ${reading.zoneId}',
      ));
    }

    // 2) sensor type
    if (!_knownSensors.contains(reading.sensorType)) {
      return Err(ValidationFailure(
        'نوع حساس غير معروف: ${reading.sensorType}',
      ));
    }

    // 3) quality
    if (!_knownQualities.contains(reading.quality)) {
      return Err(ValidationFailure(
        'جودة قراءة غير معروفة: ${reading.quality}',
      ));
    }

    // 4) value bounds
    final valueErr = _validateValue(reading.sensorType, reading.value);
    if (valueErr != null) return Err(ValidationFailure(valueErr));

    // 5) freshness
    final now = DateTime.now().toUtc();
    final diff = now.difference(reading.timestampUtc);
    if (diff > _maxAge) {
      return Err(ValidationFailure(
        'القراءة قديمة جداً (${diff.inDays} يوم)',
      ));
    }
    if (diff.inMinutes < -1) {
      return Err(const ValidationFailure('طابع زمني في المستقبل'));
    }

    // 6) insert
    final dao = TelemetryDao(_db);
    await dao.insertPoints([
      TelemetryPointsCompanion(
        zoneId: Value(reading.zoneId),
        sensorType: Value(reading.sensorType),
        value: Value(reading.value),
        unit: Value(reading.unit),
        quality: Value(reading.quality),
        timestamp: Value(reading.timestampUtc),
      ),
    ]);

    return const Ok(null);
  }

  String? _validateValue(String sensorType, double? value) {
    if (value == null) return null; // missing is allowed
    if (value.isNaN || value.isInfinite) return 'قيمة غير صالحة';
    switch (sensorType) {
      case 'soil_moisture':
        if (value < 0 || value > 100) return 'قيمة رطوبة خارج النطاق (0-100)';
        return null;
      case 'ec':
        if (value < 0 || value > 100) return 'قيمة EC خارج النطاق';
        return null;
      case 'tank_level':
        if (value < 0 || value > 100) return 'مستوى الخزان خارج النطاق';
        return null;
      case 'battery':
        if (value < 0) return 'قيمة بطارية سالبة';
        return null;
      case 'flow':
        if (value < 0) return 'قيمة تدفق سالبة';
        return null;
      case 'pump_current':
        if (value < 0) return 'قيمة تيار سالبة';
        return null;
      default:
        return null;
    }
  }
}