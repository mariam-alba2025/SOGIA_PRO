// lib/features/weather/data/open_meteo_weather_repository.dart
import 'package:dio/dio.dart';

import '../domain/weather_repository.dart';
import '../domain/weather_snapshot.dart';

/// مزوّد Open-Meteo. بلا مفتاح API، مجاني للاستخدام غير التجاري.
/// التوثيق: https://open-meteo.com/en/docs
class OpenMeteoWeatherRepository implements WeatherRepository {
  final Dio _dio;
  OpenMeteoWeatherRepository(this._dio);

  static const String _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  @override
  Future<WeatherSnapshot> fetchCurrent({
    required double lat,
    required double lng,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _baseUrl,
      queryParameters: {
        'latitude': lat,
        'longitude': lng,
        'current': 'temperature_2m,relative_humidity_2m,weather_code',
        'hourly': 'precipitation_probability',
        'timezone': 'auto',
        'forecast_days': 1,
      },
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty Open-Meteo response');
    }
    return WeatherSnapshot.fromOpenMeteo(
      data,
      fetchedAt: DateTime.now().toUtc(),
    );
  }
}