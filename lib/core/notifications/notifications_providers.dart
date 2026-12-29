// lib/core/notifications/notifications_providers.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/database_provider.dart';
import 'notification_preferences.dart';
import 'notification_service.dart';

/// المفتاح العام لـ ScaffoldMessenger — يمرّره SuqyaApp إلى MaterialApp.router
/// (عبر scaffoldMessengerKey). يُستخدم لعرض SnackBar من أي مكان.
final messengerKeyProvider = Provider<GlobalKey<ScaffoldMessengerState>>((ref) {
  return GlobalKey<ScaffoldMessengerState>();
});

final notificationPreferencesProvider =
NotifierProvider<NotificationPrefsNotifier, NotificationPreferences>(
  NotificationPrefsNotifier.new,
);

class NotificationPrefsNotifier extends Notifier<NotificationPreferences> {
  @override
  NotificationPreferences build() {
    _load();
    return const NotificationPreferences();
  }

  Future<void> _load() async {
    try {
      final db = await ref.read(appDatabaseProvider.future);
      state = await loadNotificationPrefs(db);
    } catch (_) {
      // نُبقي الافتراضيات إن فشل التحميل.
    }
  }

  Future<void> setCritical(bool v) async {
    state = state.copyWith(critical: v);
    await _save();
  }

  Future<void> setWarning(bool v) async {
    state = state.copyWith(warning: v);
    await _save();
  }

  Future<void> setInfo(bool v) async {
    state = state.copyWith(info: v);
    await _save();
  }

  Future<void> _save() async {
    try {
      final db = await ref.read(appDatabaseProvider.future);
      await saveNotificationPrefs(db, state);
    } catch (_) {
      // تجاهل.
    }
  }
}

final devNotificationServiceProvider = Provider<NotificationService>((ref) {
  final messengerKey = ref.watch(messengerKeyProvider);
  final service = DevNotificationService(
    messengerKey,
        (severity) => ref.read(notificationPreferencesProvider).isAllowed(severity),
  );
  ref.onDispose(service.dispose);
  return service;
});