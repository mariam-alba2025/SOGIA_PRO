// test/helpers/test_overrides.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro_sogia/features/weather/data/weather_providers.dart';
import 'package:pro_sogia/features/weather/domain/weather_repository.dart';
import 'package:pro_sogia/features/weather/domain/weather_snapshot.dart';

List<Override> testOverrides() => [
  weatherRepositoryProvider.overrideWithValue(const _FakeWeatherRepository()),
];

class _FakeWeatherRepository implements WeatherRepository {
  const _FakeWeatherRepository();

  @override
  Future<WeatherSnapshot> fetchCurrent({
    required double lat,
    required double lng,
  }) async {
    final now = DateTime.now().toUtc();
    return WeatherSnapshot(
      temperatureC: 28,
      humidityPercent: 45,
      conditionAr: 'مشمس جزئياً',
      rainChancePercent: 10,
      weatherCode: '2',
      fetchedAt: now,
      validUntil: now.add(const Duration(minutes: 30)),
    );
  }
}