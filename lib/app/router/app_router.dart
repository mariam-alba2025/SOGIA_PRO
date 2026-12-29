// lib/app/router/app_router.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/auth/domain/user.dart';
import '../../features/auth/presentation/auth_routes.dart';
import '../../features/auth/presentation/auth_state.dart';
import '../../features/auth/presentation/pages/profile_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/notifications/presentation/notifications_routes.dart';
import '../../features/reports/presentation/reports_routes.dart';
import '../../features/settings/presentation/settings_routes.dart';
import '../../features/zones/presentation/pages/zones_page.dart';
import '../../features/zones/presentation/zones_routes.dart';
import 'main_shell.dart';
import 'routes.dart';
import 'splash_page.dart';

const String _homeAfterLogin = Routes.dashboard;

final appRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _AuthRefreshNotifier(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: Routes.login,
    refreshListenable: refresh,
    redirect: _redirect(ref),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, __) => const SplashPage()),
      ...ref.watch(authRoutesProvider),
      ...ref.watch(zonesRoutesProvider),
      ...ref.watch(reportsRoutesProvider),
      ...ref.watch(settingsRoutesProvider),
      ...ref.watch(notificationsRoutesProvider),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.dashboard,
              builder: (_, __) => const DashboardPage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.zones,
              builder: (_, __) => const ZonesPage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.alerts,
              builder: (_, __) => const AlertsPage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.profile,
              builder: (_, __) => const ProfilePage(),
            ),
          ]),
        ],
      ),
    ],
  );
});

FutureOr<String?> Function(BuildContext, GoRouterState) _redirect(Ref ref) {
  return (context, state) {
    final user = ref.read(authStateProvider);
    final location = state.uri.path;

    if (user == null && !Routes.isPublic(location)) {
      return Routes.login;
    }

    if (user != null &&
        (location == Routes.login || location == Routes.register)) {
      return _homeAfterLogin;
    }

    return null;
  };
}

class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(Ref ref) {
    ref.listen<User?>(authStateProvider, (_, __) => notifyListeners());
  }
}