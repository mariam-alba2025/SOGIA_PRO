// lib/core/notifications/notification_preferences.dart
import 'package:drift/drift.dart' show Value;

import '../storage/database.dart';
import 'notification_event.dart';

/// تفضيلات الإشعارات (محفوظة في AppMeta).
class NotificationPreferences {
  final bool critical;
  final bool warning;
  final bool info;

  const NotificationPreferences({
    this.critical = true,
    this.warning = true,
    this.info = false,
  });

  bool isAllowed(NotificationSeverity s) => switch (s) {
    NotificationSeverity.critical => critical,
    NotificationSeverity.warning => warning,
    NotificationSeverity.info => info,
  };

  NotificationPreferences copyWith({
    bool? critical,
    bool? warning,
    bool? info,
  }) =>
      NotificationPreferences(
        critical: critical ?? this.critical,
        warning: warning ?? this.warning,
        info: info ?? this.info,
      );
}

Future<NotificationPreferences> loadNotificationPrefs(AppDatabase db) async {
  final rows = await db.select(db.appMeta).get();
  final map = {for (final r in rows) r.key: r.value};
  return NotificationPreferences(
    critical: map['notif_critical'] != 'false',
    warning: map['notif_warning'] != 'false',
    info: map['notif_info'] == 'true',
  );
}

Future<void> saveNotificationPrefs(
    AppDatabase db,
    NotificationPreferences prefs,
    ) async {
  await db.batch((b) {
    b.insertAllOnConflictUpdate(db.appMeta, [
      AppMetaCompanion(
        key: const Value('notif_critical'),
        value: Value(prefs.critical.toString()),
      ),
      AppMetaCompanion(
        key: const Value('notif_warning'),
        value: Value(prefs.warning.toString()),
      ),
      AppMetaCompanion(
        key: const Value('notif_info'),
        value: Value(prefs.info.toString()),
      ),
    ]);
  });
}