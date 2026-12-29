// lib/shared/demo/demo_farm_data.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// بيانات لوحة التحكم التجريبية (DemoMode فقط).
class DemoDashboardData {
  final bool systemHealthy;
  final int batteryPercent;
  final bool solarCharging;
  final int tankPercent;
  final bool tankSafe;
  final List<DemoZoneSummary> zones;
  final DemoAlertPreview? recentAlert;

  const DemoDashboardData({
    required this.systemHealthy,
    required this.batteryPercent,
    required this.solarCharging,
    required this.tankPercent,
    required this.tankSafe,
    required this.zones,
    required this.recentAlert,
  });
}

class DemoZoneSummary {
  final String id;
  final String displayName;
  final int moisture;
  final double ec;
  final bool hasWarning;
  final String statusLabel;

  const DemoZoneSummary({
    required this.id,
    required this.displayName,
    required this.moisture,
    required this.ec,
    required this.hasWarning,
    required this.statusLabel,
  });
}

class DemoAlertPreview {
  final String title;
  final String subtitle;
  final bool isCritical;

  const DemoAlertPreview({
    required this.title,
    required this.subtitle,
    required this.isCritical,
  });
}

final demoDashboardProvider = Provider<DemoDashboardData>((ref) {
  return const DemoDashboardData(
    systemHealthy: true,
    batteryPercent: 78,
    solarCharging: true,
    tankPercent: 72,
    tankSafe: true,
    zones: [
      DemoZoneSummary(id: 'zone_1', displayName: 'Zone 1', moisture: 68, ec: 1.2, hasWarning: false, statusLabel: 'نشط'),
      DemoZoneSummary(id: 'zone_2', displayName: 'Zone 2', moisture: 74, ec: 1.1, hasWarning: false, statusLabel: 'نشط'),
      DemoZoneSummary(id: 'zone_3', displayName: 'Zone 3', moisture: 32, ec: 1.5, hasWarning: true, statusLabel: 'تنبيه'),
      DemoZoneSummary(id: 'zone_4', displayName: 'Zone 4', moisture: 61, ec: 1.3, hasWarning: false, statusLabel: 'نشط'),
    ],
    recentAlert: DemoAlertPreview(
      title: 'جفاف محتمل في التربة',
      subtitle: 'Zone 3 - رطوبة التربة 32%',
      isCritical: true,
    ),
  );
});