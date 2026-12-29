// lib/features/weather/domain/weather_repository.dart
import 'weather_snapshot.dart';

/// عقد مزوّد الطقس. التنفيذ قابل للاستبدال (Open-Meteo → مزوّد آخر).
abstract class WeatherRepository {
  Future<WeatherSnapshot> fetchCurrent({
    required double lat,
    required double lng,
  });
}