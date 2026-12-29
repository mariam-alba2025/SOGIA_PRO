// lib/core/network/api_endpoints.dart
class ApiEndpoints {
  ApiEndpoints._();

  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authRefresh = '/auth/refresh';
  static const String authForgotPassword = '/auth/forgot-password';
  static const String authResetPassword = '/auth/reset-password';

  static const String profile = '/profile';
  static const String deviceBind = '/device/bind';
  static const String farm = '/farm';
  static const String zones = '/zones';
  static const String alerts = '/alerts';
  static const String controlsCommands = '/controls/commands';
  static const String reportsSummary = '/reports/summary';

  static String zoneById(String id) => '/zones/$id';
  static String zoneTelemetry(String id) => '/zones/$id/telemetry';
  static String alertReview(String id) => '/alerts/$id/review';
  static String commandById(String id) => '/controls/commands/$id';
}