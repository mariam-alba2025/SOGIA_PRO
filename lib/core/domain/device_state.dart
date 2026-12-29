// lib/core/domain/device_state.dart

/// الحالة الفعلية للمضخة كما يبلّغ عنها ESP32 في device_status.
///
/// لا تُشتق من [CommandStatus]: الأمر المرسل ≠ تنفيذ فعلي على العتاد.
enum PumpState {
  running,
  stopped,
  unknown,
}

/// الحالة الفعلية لصمام منطقة كما يبلّغ عنها ESP32.
enum ValveState {
  open,
  closed,
  unknown,
}