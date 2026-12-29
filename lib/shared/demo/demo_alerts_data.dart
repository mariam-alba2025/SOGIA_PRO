// lib/shared/demo/demo_alerts_data.dart
import '../../features/alerts/domain/alert.dart';

/// قائمة تنبيهات تجريبية (تُستخدم للبذر الأولي فقط).
List<Alert> demoAlerts() {
  final now = DateTime.now();
  return [
    Alert(
      id: 'a1',
      code: 'low_soil_moisture',
      severity: AlertSeverity.critical,
      zoneId: 'zone_3',
      title: 'جفاف محتمل في التربة',
      description:
      'رطوبة التربة في Zone 3 انخفضت إلى 32% (أقل من حد بدء الري 30%).',
      cause: 'رطوبة التربة: 32%',
      suggestedAction:
      'ابدأ دورة ري يدوية من صفحة المنطقة، أو تحقق من نشاط المضخة.',
      createdAt: now.subtract(const Duration(minutes: 15)),
      lastSeenAt: now.subtract(const Duration(minutes: 5)),
      repeatCount: 3,
    ),
    Alert(
      id: 'a2',
      code: 'pump_without_flow',
      severity: AlertSeverity.critical,
      zoneId: 'zone_1',
      title: 'تشغيل المضخة دون تدفق',
      description:
      'المضخة الرئيسية تعمل منذ 30 ثانية، لكن حساس التدفق لا يسجل مروراً.',
      cause: 'التدفق: 0',
      suggestedAction: 'تحقق فوراً من الصمامات والمضخة ووصلات الأنابيب.',
      createdAt: now.subtract(const Duration(hours: 2)),
      lastSeenAt: now.subtract(const Duration(hours: 2)),
      reviewStatus: AlertReviewStatus.reviewed,
    ),
    Alert(
      id: 'a3',
      code: 'high_ec',
      severity: AlertSeverity.warning,
      zoneId: 'zone_2',
      title: 'ارتفاع ملوحة في Zone 2',
      description: 'قيمة EC تجاوزت الحد المعتمد للمنطقة.',
      cause: 'EC: 2.1 dS/m',
      suggestedAction:
      'راقب القراءة. لا توجد مضخة تسميد آلية في النظام.',
      createdAt: now.subtract(const Duration(hours: 3)),
      lastSeenAt: now.subtract(const Duration(hours: 1)),
      repeatCount: 2,
    ),
    Alert(
      id: 'a4',
      code: 'low_battery',
      severity: AlertSeverity.warning,
      title: 'انخفاض مستوى البطارية',
      description: 'مستوى البطارية 25% والشحن الشمسي غير كافٍ حالياً.',
      cause: 'البطارية: 25%',
      suggestedAction: 'قلّل الاستهلاك أو افحص ألواح الطاقة الشمسية.',
      createdAt: now.subtract(const Duration(hours: 5)),
      lastSeenAt: now.subtract(const Duration(hours: 5)),
    ),
    Alert(
      id: 'a5',
      code: 'irrigation_started',
      severity: AlertSeverity.info,
      zoneId: 'zone_3',
      title: 'بدء دورة ري تلقائية',
      description:
      'بدأت دورة ري تلقائية لـ Zone 3 لأن الرطوبة بلغت حد البدء.',
      suggestedAction: 'لا إجراء — الدورة تعمل تلقائياً.',
      createdAt: now.subtract(const Duration(hours: 8)),
      lastSeenAt: now.subtract(const Duration(hours: 8)),
    ),
    Alert(
      id: 'a6',
      code: 'connection_restored',
      severity: AlertSeverity.info,
      title: 'عودة الاتصال مع ESP32',
      description: 'تمت استعادة الاتصال مع وحدة التحكم بعد انقطاع.',
      suggestedAction: 'لا إجراء.',
      createdAt: now.subtract(const Duration(days: 1)),
      lastSeenAt: now.subtract(const Duration(days: 1)),
      reviewStatus: AlertReviewStatus.reviewed,
      resolveStatus: AlertResolveStatus.resolved,
    ),
  ];
}