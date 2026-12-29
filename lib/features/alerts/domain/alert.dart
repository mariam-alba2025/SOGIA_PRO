// lib/features/alerts/domain/alert.dart

/// درجة خطورة التنبيه (وفق القسم 11.1 من الوثيقة).
enum AlertSeverity { critical, warning, info }

/// حالة مراجعة التنبيه. المراجعة ≠ الحل.
enum AlertReviewStatus { notReviewed, reviewed }

/// حالة حل التنبيه.
enum AlertResolveStatus { unresolved, resolved }

/// تنبيه واحد في مركز التنبيهات.
class Alert {
  final String id;

  /// معرّف نوع التنبيه للدمج (مثل low_soil_moisture).
  /// يُستخدم مع [zoneId] كمفتاح دمج للتنبيهات المتكررة.
  final String code;

  final AlertSeverity severity;
  final String? zoneId;
  final String title;
  final String description;
  final String? cause;
  final String suggestedAction;
  final DateTime createdAt;
  final DateTime lastSeenAt;
  final int repeatCount;
  final AlertReviewStatus reviewStatus;
  final AlertResolveStatus resolveStatus;

  const Alert({
    required this.id,
    required this.code,
    required this.severity,
    this.zoneId,
    required this.title,
    required this.description,
    this.cause,
    required this.suggestedAction,
    required this.createdAt,
    required this.lastSeenAt,
    this.repeatCount = 1,
    this.reviewStatus = AlertReviewStatus.notReviewed,
    this.resolveStatus = AlertResolveStatus.unresolved,
  });

  bool get isResolved => resolveStatus == AlertResolveStatus.resolved;
  bool get isReviewed => reviewStatus == AlertReviewStatus.reviewed;

  Alert copyWith({
    String? id,
    String? code,
    AlertSeverity? severity,
    String? zoneId,
    String? title,
    String? description,
    String? cause,
    String? suggestedAction,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    int? repeatCount,
    AlertReviewStatus? reviewStatus,
    AlertResolveStatus? resolveStatus,
  }) {
    return Alert(
      id: id ?? this.id,
      code: code ?? this.code,
      severity: severity ?? this.severity,
      zoneId: zoneId ?? this.zoneId,
      title: title ?? this.title,
      description: description ?? this.description,
      cause: cause ?? this.cause,
      suggestedAction: suggestedAction ?? this.suggestedAction,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      repeatCount: repeatCount ?? this.repeatCount,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      resolveStatus: resolveStatus ?? this.resolveStatus,
    );
  }
}