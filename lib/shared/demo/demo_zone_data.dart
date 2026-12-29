// lib/shared/demo/demo_zone_data.dart
import 'demo_farm_data.dart';

/// تفاصيل منطقة واحدة للعرض في صفحة المنطقة (DemoMode فقط).
class DemoZoneDetail {
  final String id;
  final String displayName;
  final bool isHealthy;
  final int moisture;
  final double ec;
  final String ecStatus;
  final String flowStatus;
  final bool flowPresent;
  final String pumpState;
  final String valveState;
  final int moistureStart;
  final int moistureStop;
  final String lastReadingAt;
  final DemoAlertPreview? lastAlert;

  /// حالة التحكم — للتحكم بالأزرار (8.3+).
  final bool isPumpRunning;
  final bool isManualRunning;
  final bool isSuspendedByUser;

  const DemoZoneDetail({
    required this.id,
    required this.displayName,
    required this.isHealthy,
    required this.moisture,
    required this.ec,
    required this.ecStatus,
    required this.flowStatus,
    required this.flowPresent,
    required this.pumpState,
    required this.valveState,
    required this.moistureStart,
    required this.moistureStop,
    required this.lastReadingAt,
    required this.lastAlert,
    this.isPumpRunning = false,
    this.isManualRunning = false,
    this.isSuspendedByUser = false,
  });
}

DemoZoneDetail? demoZoneDetailFor(String zoneId) {
  switch (zoneId) {
    case 'zone_1':
      return const DemoZoneDetail(
        id: 'zone_1',
        displayName: 'Zone 1 — المنطقة الأولى',
        isHealthy: true,
        moisture: 68,
        ec: 1.2,
        ecStatus: 'منخفضة',
        flowStatus: 'طبيعي',
        flowPresent: true,
        pumpState: 'متوقفة تلقائياً',
        valveState: 'التشغيل الأساسي يتم تلقائياً بواسطة ESP32',
        moistureStart: 30,
        moistureStop: 45,
        lastReadingAt: 'قبل 8 ثوانٍ',
        lastAlert: null,
      );
    case 'zone_2':
      return const DemoZoneDetail(
        id: 'zone_2',
        displayName: 'Zone 2 — المنطقة الثانية',
        isHealthy: true,
        moisture: 74,
        ec: 1.1,
        ecStatus: 'منخفضة',
        flowStatus: 'طبيعي',
        flowPresent: true,
        pumpState: 'متوقفة تلقائياً',
        valveState: 'التشغيل الأساسي يتم تلقائياً بواسطة ESP32',
        moistureStart: 30,
        moistureStop: 45,
        lastReadingAt: 'قبل 10 ثوانٍ',
        lastAlert: null,
      );
    case 'zone_3':
      return const DemoZoneDetail(
        id: 'zone_3',
        displayName: 'Zone 3 — المنطقة الثالثة',
        isHealthy: false,
        moisture: 32,
        ec: 1.5,
        ecStatus: 'طبيعية',
        flowStatus: 'طبيعي',
        flowPresent: true,
        pumpState: 'تعمل الآن',
        valveState: 'التشغيل الأساسي يتم تلقائياً بواسطة ESP32',
        moistureStart: 30,
        moistureStop: 45,
        lastReadingAt: 'قبل 5 ثوانٍ',
        lastAlert: DemoAlertPreview(
          title: 'جفاف محتمل في التربة',
          subtitle: 'Zone 3 - رطوبة التربة 32%',
          isCritical: true,
        ),
      );
    case 'zone_4':
      return const DemoZoneDetail(
        id: 'zone_4',
        displayName: 'Zone 4 — المنطقة الرابعة',
        isHealthy: true,
        moisture: 61,
        ec: 1.3,
        ecStatus: 'منخفضة',
        flowStatus: 'طبيعي',
        flowPresent: true,
        pumpState: 'متوقفة تلقائياً',
        valveState: 'التشغيل الأساسي يتم تلقائياً بواسطة ESP32',
        moistureStart: 30,
        moistureStop: 45,
        lastReadingAt: 'قبل 12 ثانية',
        lastAlert: null,
      );
    default:
      return null;
  }
}