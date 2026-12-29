// lib/app/router/routes.dart

class Routes {
  Routes._();

  // ── Public ───────────────────────────────────
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  // ── Protected ────────────────────────────────
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String zones = '/zones';
  static const String alerts = '/alerts';
  static const String reports = '/reports';
  static const String settings = '/settings';
  static const String notificationSettings = '/settings/notifications';
  static const String help = '/help';
  static const String about = '/about';

  // ── Dynamic ──────────────────────────────────
  static const String zoneDetailPattern = '/zones/:zoneId';
  static String zoneDetail(String zoneId) => '/zones/$zoneId';

  // ── Public path set ──────────────────────────
  static const Set<String> _publicPaths = {
    splash,
    login,
    register,
    forgotPassword,
    resetPassword,
  };

  static bool isPublic(String path) => _publicPaths.contains(path);
}