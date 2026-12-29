// lib/features/settings/presentation/settings_routes.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../about/presentation/pages/about_page.dart';
import '../../help/presentation/pages/help_page.dart';
import 'pages/settings_page.dart';

/// مسارات صفحات الإعدادات والمساعدة وعن النظام (مجمّعة لأنها مترابطة).
final settingsRoutesProvider = Provider<List<RouteBase>>((ref) => [
  GoRoute(
    path: Routes.settings,
    builder: (_, __) => const SettingsPage(),
  ),
  GoRoute(
    path: Routes.help,
    builder: (_, __) => const HelpPage(),
  ),
  GoRoute(
    path: Routes.about,
    builder: (_, __) => const AboutPage(),
  ),
]);