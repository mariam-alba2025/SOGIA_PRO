// lib/core/constants/app_constants.dart

/// ثوابت عامة للتطبيق.
///
///  لا تحتوي قيم معايرة العتاد (حد الخزان، حد EC، حدود التدفق).
/// تلك حقول قابلة للضبط من الإعدادات، بلا قيم افتراضية في كود الإنتاج.
class AppConstants {
  AppConstants._();

  static const String appName = 'سُقيا';
  static const String appVersion = '1.0.0';

  /// نسخة عقد الاتصال. مسوّدة حتى اعتماد فريق العتاد.
  static const String schemaVersion = '1.0.0';

  // ── حدود التحقق من حدّي الرطوبة ─────────────────────────
  // 0 ≤ start < stop ≤ 100 (وفق القسم 6.2 من الوثيقة).
  // هذه حدود تحقق فقط، وليست قيماً افتراضية للمعايرة.
  static const int moistureMin = 0;
  static const int moistureMax = 100;
}