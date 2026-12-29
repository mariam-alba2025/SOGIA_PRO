// lib/core/domain/command_status.dart

/// دورة حياة أمر تحكم من لحظة إرساله حتى نهايته.
///
/// منفصلة تماماً عن [DeviceState] و [AutoPolicy] و [ManualOverride].
enum CommandStatus {
  /// أُرسل الأمر، لم يصل ACK بعد.
  sent,

  /// استلم ESP32 الأمر وبدأ التحقق.
  accepted,

  /// رفض ESP32 الأمر (سلامة/صلاحية). reason إلزامي.
  rejected,

  /// نُفّذ الأمر فعلياً على العتاد.
  executed,

  /// فشل تنفيذ بعد القبول. reason إلزامي.
  failed,

  /// انتهت صلاحية الأمر قبل الوصول/التنفيذ.
  expired,
}