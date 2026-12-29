// lib/core/domain/manual_override.dart

/// حالة التدخل اليدوي على منطقة. مستقلة عن [AutoPolicy].
enum ManualOverride {
  /// لا تدخل يدوي نشط.
  none,

  /// المزارع شغّل يدوياً والري جارٍ.
  running,

  /// المزارع أوقف يدوياً أثناء دورة.
  stoppedByUser,
}