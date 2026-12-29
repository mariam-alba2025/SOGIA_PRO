// lib/core/domain/auto_policy.dart

/// سياسة التحكم التلقائي لمنطقة.
/// مستقلة عن [ManualOverride] و [GlobalEmergency] و [DeviceState] و [CommandStatus].
enum AutoPolicy {
  /// التلقائي مسموح ويقيّم دورة المنطقة.
  active,

  /// المزارع أوقف يدوياً؛ التلقائي معطّل حتى استئناف صريح.
  suspendedByUser,

  /// المزارع شغّل يدوياً؛ التلقائي مُعلّق مؤقتاً حتى بلوغ حد الإيقاف.
  suspendedByManual,

  /// ESP32 فرض تعطيلاً بسبب شرط سلامة محلي (خزان/حساس/تدفق).
  blockedBySafety,
}