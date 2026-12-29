// lib/features/weather/domain/weather_snapshot.dart

/// لقطة طقس واحدة. validUntil تُحدّد صلاحية البيانات —
/// بعدها لا يجوز اعتبارها حديثة (وفق القسم 7 من الوثيقة).
class WeatherSnapshot {
  final double temperatureC;
  final double humidityPercent;
  final String conditionAr;
  final int rainChancePercent;
  final String weatherCode;
  final DateTime fetchedAt;
  final DateTime validUntil;

  const WeatherSnapshot({
    required this.temperatureC,
    required this.humidityPercent,
    required this.conditionAr,
    required this.rainChancePercent,
    required this.weatherCode,
    required this.fetchedAt,
    required this.validUntil,
  });

  /// هل انتهت صلاحية البيانات؟
  bool get isStale => DateTime.now().toUtc().isAfter(validUntil);

  /// يبني من استجابة Open-Meteo.
  factory WeatherSnapshot.fromOpenMeteo(
      Map<String, dynamic> json, {
        required DateTime fetchedAt,
        Duration validity = const Duration(minutes: 30),
      }) {
    final current = json['current'] as Map<String, dynamic>?;
    if (current == null) {
      throw const FormatException('Missing "current" in Open-Meteo response');
    }
    final temp = (current['temperature_2m'] as num?)?.toDouble() ?? 0;
    final humidity = (current['relative_humidity_2m'] as num?)?.toDouble() ?? 0;
    final code = (current['weather_code'] as num?)?.toInt() ?? -1;

    int rainChance = 0;
    final hourly = json['hourly'] as Map<String, dynamic>?;
    if (hourly != null) {
      final probs = hourly['precipitation_probability'] as List?;
      if (probs != null && probs.isNotEmpty) {
        final first = probs.first;
        if (first is num) rainChance = first.toInt();
      }
    }

    return WeatherSnapshot(
      temperatureC: temp,
      humidityPercent: humidity,
      conditionAr: _arLabelFromWmo(code),
      rainChancePercent: rainChance,
      weatherCode: code.toString(),
      fetchedAt: fetchedAt,
      validUntil: fetchedAt.add(validity),
    );
  }
}

/// ترجمة أكواد WMO إلى وصف عربي مبسّط.
String _arLabelFromWmo(int code) {
  if (code == 0) return 'مشمس';
  if (code >= 1 && code <= 2) return 'مشمس جزئياً';
  if (code == 3) return 'غائم';
  if (code >= 45 && code <= 48) return 'ضباب';
  if (code >= 51 && code <= 67) return 'مطر';
  if (code >= 71 && code <= 77) return 'ثلج';
  if (code >= 80 && code <= 82) return 'زخات مطر';
  if (code >= 95) return 'رعد';
  return 'غير معروف';
}