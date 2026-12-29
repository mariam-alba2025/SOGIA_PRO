// lib/shared/demo/demo_telemetry_data.dart

/// نقطة في سلسلة زمنية للرسم البياني.
class DemoChartPoint {
  final DateTime ts;
  final double value;
  const DemoChartPoint({required this.ts, required this.value});
}

/// سلسلة زمنية لمنطقة واحدة.
class DemoTimeSeries {
  final List<DemoChartPoint> moisture24h;
  final List<DemoChartPoint> moisture7d;

  const DemoTimeSeries({
    required this.moisture24h,
    required this.moisture7d,
  });
}