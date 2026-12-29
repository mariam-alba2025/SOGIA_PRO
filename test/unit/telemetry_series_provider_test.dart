// test/unit/telemetry_series_provider_test.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/features/zones/data/zones_providers.dart';

void main() {
  test('returns 24h and 7d series from seeded DB', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final series =
    await container.read(telemetrySeriesProvider('zone_1').future);

    expect(series.moisture24h.length, greaterThan(0));
    expect(series.moisture24h.length, inInclusiveRange(23, 25));
    expect(series.moisture7d.length, greaterThan(0));
    expect(series.moisture7d.length, inInclusiveRange(6, 8));

    for (final p in series.moisture24h) {
      expect(p.value, inInclusiveRange(0, 100));
    }
    for (final p in series.moisture7d) {
      expect(p.value, inInclusiveRange(0, 100));
    }
  });

  test('returns empty series for unknown zone', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final series =
    await container.read(telemetrySeriesProvider('zone_99').future);

    expect(series.moisture24h, isEmpty);
    expect(series.moisture7d, isEmpty);
  });
}