// lib/features/weather/data/weather_providers.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/weather_repository.dart';
import '../domain/weather_snapshot.dart';
import 'open_meteo_weather_repository.dart';

/// Dio مشترك. مؤقتاً هنا — يُنقل لـ core/network/ في المرحلة 10.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));
  ref.onDispose(dio.close);
  return dio;
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return OpenMeteoWeatherRepository(ref.watch(dioProvider));
});

/// موقع المزرعة (placeholder مؤقت — Sana'a).
/// يُستبدل بإعدادات المزرعة في المرحلة 10.
final weatherLocationProvider =
Provider<({double lat, double lng})>((ref) {
  return (lat: 15.3694, lng: 44.1910);
});

/// الطقس الحالي (يُجدَّد عند ref.invalidate(weatherProvider)).
final weatherProvider = FutureProvider<WeatherSnapshot>((ref) async {
  final repo = ref.watch(weatherRepositoryProvider);
  final loc = ref.watch(weatherLocationProvider);
  return repo.fetchCurrent(lat: loc.lat, lng: loc.lng);
});