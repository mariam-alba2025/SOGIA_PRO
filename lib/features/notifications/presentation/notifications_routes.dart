// lib/features/notifications/presentation/notifications_routes.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import 'pages/notification_settings_page.dart';

final notificationsRoutesProvider = Provider<List<RouteBase>>((ref) => [
  GoRoute(
    path: Routes.notificationSettings,
    builder: (_, __) => const NotificationSettingsPage(),
  ),
]);