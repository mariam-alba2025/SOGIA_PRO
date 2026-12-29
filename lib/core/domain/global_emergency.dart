// lib/core/domain/global_emergency.dart

/// حالة الطوارئ العامة للمزرعة.
///
/// عند [active] يُمنع أي تشغيل بغضّ النظر عن أي محور آخر
/// ([AutoPolicy] / [ManualOverride]).
enum GlobalEmergency {
  normal,
  active,
}