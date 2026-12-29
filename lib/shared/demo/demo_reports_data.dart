// lib/shared/demo/demo_reports_data.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/alerts/domain/alert.dart';

/// ملخص تقرير لمؤشّر واحد.
class DemoMetricSummary {
  final String title;
  final String avgValue;
  final String minValue;
  final String maxValue;
  final String trend; // '▲' / '▼' / '—'
  final String trendNote;

  const DemoMetricSummary({
    required this.title,
    required this.avgValue,
    required this.minValue,
    required this.maxValue,
    required this.trend,
    required this.trendNote,
  });
}

/// ملخص منطقة في تبويب المقارنة.
class DemoZoneCompare {
  final String zoneId;
  final String displayName;
  final int moistureAvg;
  final double ecAvg;
  final String flowStatus;

  const DemoZoneCompare({
    required this.zoneId,
    required this.displayName,
    required this.moistureAvg,
    required this.ecAvg,
    required this.flowStatus,
  });
}

/// ملخص التنبيهات (بحسب الخطورة).
class DemoAlertsSummary {
  final int criticalCount;
  final int warningCount;
  final int infoCount;
  final int resolvedCount;

  const DemoAlertsSummary({
    required this.criticalCount,
    required this.warningCount,
    required this.infoCount,
    required this.resolvedCount,
  });
}

/// كل بيانات صفحة التقارير.
class DemoReportsData {
  final DemoMetricSummary moistureWeek;
  final DemoMetricSummary moistureMonth;
  final DemoMetricSummary ecWeek;
  final DemoMetricSummary flowWeek;
  final List<DemoZoneCompare> zonesCompare;
  final DemoAlertsSummary alertsSummary;

  const DemoReportsData({
    required this.moistureWeek,
    required this.moistureMonth,
    required this.ecWeek,
    required this.flowWeek,
    required this.zonesCompare,
    required this.alertsSummary,
  });
}

final demoReportsProvider = Provider<DemoReportsData>((ref) {
  return const DemoReportsData(
    moistureWeek: DemoMetricSummary(
      title: 'رطوبة التربة — متوسط الأسبوع',
      avgValue: '62%',
      minValue: '32%',
      maxValue: '78%',
      trend: '▼',
      trendNote: 'انخفاض 4% عن الأسبوع السابق',
    ),
    moistureMonth: DemoMetricSummary(
      title: 'رطوبة التربة — متوسط الشهر',
      avgValue: '65%',
      minValue: '30%',
      maxValue: '82%',
      trend: '—',
      trendNote: 'مستقر مقارنة بالشهر السابق',
    ),
    ecWeek: DemoMetricSummary(
      title: 'ملوحة EC — متوسط الأسبوع',
      avgValue: '1.28 dS/m',
      minValue: '1.10 dS/m',
      maxValue: '1.65 dS/m',
      trend: '▲',
      trendNote: 'ارتفاع طفيف في Zone 2',
    ),
    flowWeek: DemoMetricSummary(
      title: 'تدفق المياه — متوسط الأسبوع',
      avgValue: 'طبيعي 91% من الوقت',
      minValue: '0 (توقف)',
      maxValue: 'نشط',
      trend: '—',
      trendNote: 'لا توجد أحداث تدفق شاذة',
    ),
    zonesCompare: [
      DemoZoneCompare(zoneId: 'zone_1', displayName: 'Zone 1', moistureAvg: 68, ecAvg: 1.2, flowStatus: 'طبيعي'),
      DemoZoneCompare(zoneId: 'zone_2', displayName: 'Zone 2', moistureAvg: 74, ecAvg: 1.1, flowStatus: 'طبيعي'),
      DemoZoneCompare(zoneId: 'zone_3', displayName: 'Zone 3', moistureAvg: 40, ecAvg: 1.5, flowStatus: 'طبيعي'),
      DemoZoneCompare(zoneId: 'zone_4', displayName: 'Zone 4', moistureAvg: 61, ecAvg: 1.3, flowStatus: 'طبيعي'),
    ],
    alertsSummary: DemoAlertsSummary(
      criticalCount: 2,
      warningCount: 2,
      infoCount: 2,
      resolvedCount: 1,
    ),
  );
});

/// أداة مساعدة لتحويل التعداد إلى تسمية عربية (تُستخدم لاحقاً).
String severityLabel(AlertSeverity s) => switch (s) {
  AlertSeverity.critical => 'حرج',
  AlertSeverity.warning => 'تحذير',
  AlertSeverity.info => 'معلوماتي',
};