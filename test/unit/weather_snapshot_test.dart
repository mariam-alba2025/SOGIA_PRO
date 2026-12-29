// test/unit/weather_snapshot_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/features/weather/domain/weather_snapshot.dart';

void main() {
  Map<String, dynamic> sampleJson({
    double temp = 28.5,
    double humidity = 45,
    int code = 2,
    List<int> probs = const [10, 20, 30],
  }) {
    return {
      'current': {
        'temperature_2m': temp,
        'relative_humidity_2m': humidity,
        'weather_code': code,
      },
      'hourly': {
        'precipitation_probability': probs,
      },
    };
  }

  group('WeatherSnapshot.fromOpenMeteo', () {
    test('parses basic fields', () {
      final fetchedAt = DateTime.now().toUtc();
      final snap = WeatherSnapshot.fromOpenMeteo(
        sampleJson(),
        fetchedAt: fetchedAt,
      );
      expect(snap.temperatureC, 28.5);
      expect(snap.humidityPercent, 45);
      expect(snap.conditionAr, 'مشمس جزئياً');
      expect(snap.rainChancePercent, 10);
      expect(snap.fetchedAt, fetchedAt);
      expect(snap.validUntil, fetchedAt.add(const Duration(minutes: 30)));
      expect(snap.isStale, isFalse);
    });

    test('maps WMO codes to Arabic labels', () {
      String label(int code) => WeatherSnapshot.fromOpenMeteo(
        sampleJson(code: code),
        fetchedAt: DateTime.now().toUtc(),
      ).conditionAr;

      expect(label(0), 'مشمس');
      expect(label(2), 'مشمس جزئياً');
      expect(label(3), 'غائم');
      expect(label(45), 'ضباب');
      expect(label(61), 'مطر');
      expect(label(75), 'ثلج');
      expect(label(80), 'زخات مطر');
      expect(label(95), 'رعد');
    });

    test('missing current throws FormatException', () {
      expect(
            () => WeatherSnapshot.fromOpenMeteo(
          <String, dynamic>{},
          fetchedAt: DateTime.now().toUtc(),
        ),
        throwsFormatException,
      );
    });

    test('empty hourly precipitation list → rainChance 0', () {
      final snap = WeatherSnapshot.fromOpenMeteo(
        sampleJson(probs: const []),
        fetchedAt: DateTime.now().toUtc(),
      );
      expect(snap.rainChancePercent, 0);
    });

    test('isStale true after validUntil passes', () {
      final fetchedAt =
      DateTime.now().toUtc().subtract(const Duration(hours: 2));
      final snap = WeatherSnapshot.fromOpenMeteo(
        sampleJson(),
        fetchedAt: fetchedAt,
        validity: const Duration(minutes: 30),
      );
      expect(snap.isStale, isTrue);
    });
  });
}