// test/unit/notification_preferences_test.dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/notifications/notification_event.dart';
import 'package:pro_sogia/core/notifications/notification_preferences.dart';
import 'package:pro_sogia/core/storage/database.dart';

void main() {
  group('NotificationPreferences (model)', () {
    test('defaults: critical/warning true, info false', () {
      const p = NotificationPreferences();
      expect(p.critical, isTrue);
      expect(p.warning, isTrue);
      expect(p.info, isFalse);
    });

    test('isAllowed matches fields', () {
      const p = NotificationPreferences(critical: true, warning: false, info: true);
      expect(p.isAllowed(NotificationSeverity.critical), isTrue);
      expect(p.isAllowed(NotificationSeverity.warning), isFalse);
      expect(p.isAllowed(NotificationSeverity.info), isTrue);
    });

    test('copyWith changes single field only', () {
      const p = NotificationPreferences();
      final updated = p.copyWith(warning: false);
      expect(updated.critical, isTrue);
      expect(updated.warning, isFalse);
      expect(updated.info, isFalse);
    });
  });

  group('load / save round-trip', () {
    late AppDatabase db;
    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('empty DB → defaults', () async {
      final loaded = await loadNotificationPrefs(db);
      expect(loaded.critical, isTrue);
      expect(loaded.warning, isTrue);
      expect(loaded.info, isFalse);
    });

    test('save → load preserves values', () async {
      const prefs = NotificationPreferences(
        critical: false,
        warning: true,
        info: true,
      );
      await saveNotificationPrefs(db, prefs);

      final loaded = await loadNotificationPrefs(db);
      expect(loaded.critical, isFalse);
      expect(loaded.warning, isTrue);
      expect(loaded.info, isTrue);
    });

    test('save multiple times overwrites', () async {
      await saveNotificationPrefs(db, const NotificationPreferences(critical: false));
      await saveNotificationPrefs(db, const NotificationPreferences(critical: true));

      final loaded = await loadNotificationPrefs(db);
      expect(loaded.critical, isTrue);
    });
  });
}