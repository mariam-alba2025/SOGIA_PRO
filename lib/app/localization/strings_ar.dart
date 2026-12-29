// lib/app/localization/strings_ar.dart

/// نصوص التطبيق العربية. الإصدار 1 عربي فقط (وفق القسم 3.2 من الوثيقة).
///
/// النصوص الخاصة بكل شاشة تُضاف في المرحلة الثالثة عند تنفيذها.
class StringsAr {
  StringsAr._();

  // ── التطبيق ─────────────────────────────────────────────
  static const String appName = 'سُقيا';
  static const String appTagline = 'إدارة ذكية للمزرعة';

  // ── عام ──────────────────────────────────────────────────
  static const String ok = 'حسناً';
  static const String cancel = 'إلغاء';
  static const String confirm = 'تأكيد';
  static const String save = 'حفظ';
  static const String edit = 'تعديل';
  static const String delete = 'حذف';
  static const String retry = 'إعادة المحاولة';
  static const String loading = 'جارٍ التحميل...';
  static const String error = 'خطأ';
  static const String warning = 'تحذير';
  static const String close = 'إغلاق';

  // ── حالة الاتصال ────────────────────────────────────────
  static const String connectionConnected = 'متصل';
  static const String connectionDisconnected = 'غير متصل';
  static const String connectionReconnecting = 'جارٍ إعادة الاتصال';
  static const String connectionDeviceOffline = 'الجهاز غير متصل';
  static const String connectionLocalOnly = 'محلي فقط';

  // ── حداثة البيانات ──────────────────────────────────────
  static const String lastUpdate = 'آخر تحديث';
  static const String live = 'مباشر';
  static const String staleData = 'بيانات قديمة';

  // ── الطوارئ ─────────────────────────────────────────────
  static const String emergencyStop = 'إيقاف طوارئ';
  static const String resumeAuto = 'استئناف تلقائي';

  // ── الري ─────────────────────────────────────────────────
  static const String startIrrigation = 'بدء الري';
  static const String stopIrrigation = 'إيقاف الري';
  static const String irrigationRunning = 'الري جارٍ';
  static const String irrigationStopped = 'الري متوقف';

  // ── درجات خطورة التنبيه ──────────────────────────────────
  static const String severityCritical = 'حرج';
  static const String severityWarning = 'تحذير';
  static const String severityInfo = 'معلوماتي';
}