// lib/core/notifications/notification_event.dart

/// درجة خطورة الإشعار (مستقلة عن AlertSeverity لتفادي اعتماد عكسي).
enum NotificationSeverity { critical, warning, info }

/// حدث إشعار واحد.
class NotificationEvent {
  final String title;
  final String body;
  final NotificationSeverity severity;
  final String? alertId;
  final DateTime timestamp;

  const NotificationEvent({
    required this.title,
    required this.body,
    required this.severity,
    this.alertId,
    required this.timestamp,
  });
}