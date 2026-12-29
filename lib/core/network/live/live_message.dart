// lib/core/network/live/live_message.dart

/// أنواع رسائل البث الحي (وفق العقد: /ws/live).
enum LiveEventType {
  telemetry('telemetry'),
  deviceStatus('device_status'),
  alertUpdated('alert_updated'),
  commandStatus('command_status');

  final String wireName;
  const LiveEventType(this.wireName);

  static LiveEventType? fromWire(String s) {
    for (final t in values) {
      if (t.wireName == s) return t;
    }
    return null;
  }
}

/// رسالة بث حي واحدة.
class LiveMessage {
  final LiveEventType type;
  final String messageId;
  final DateTime timestamp;
  final Map<String, dynamic> payload;
  final String schemaVersion;

  const LiveMessage({
    required this.type,
    required this.messageId,
    required this.timestamp,
    required this.payload,
    this.schemaVersion = '1.0.0',
  });

  factory LiveMessage.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? '';
    final type = LiveEventType.fromWire(typeName);
    if (type == null) {
      throw FormatException('نوع حدث غير معروف: $typeName');
    }
    final ts = json['timestamp'] as String?;
    if (ts == null) {
      throw const FormatException('حقل timestamp مفقود');
    }
    return LiveMessage(
      type: type,
      messageId: json['message_id'] as String? ?? '',
      timestamp: DateTime.parse(ts).toUtc(),
      payload: (json['payload'] as Map?)?.cast<String, dynamic>() ?? {},
      schemaVersion: json['schema_version'] as String? ?? '1.0.0',
    );
  }

  Map<String, dynamic> toJson() => {
    'type': type.wireName,
    'message_id': messageId,
    'timestamp': timestamp.toUtc().toIso8601String(),
    'payload': payload,
    'schema_version': schemaVersion,
  };
}