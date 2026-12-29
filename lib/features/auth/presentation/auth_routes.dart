// lib/features/auth/presentation/auth_routes.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import 'pages/forgot_password_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/reset_password_page.dart';

/// مسارات ميزة المصادقة.
/// يستهلكها appRouterProvider في lib/app/router/app_router.dart.
final authRoutesProvider = Provider<List<RouteBase>>((ref) => [
  GoRoute(path: Routes.login, builder: (_, __) => const LoginPage()),
  GoRoute(path: Routes.register, builder: (_, __) => const RegisterPage()),
  GoRoute(
    path: Routes.forgotPassword,
    builder: (_, __) => const ForgotPasswordPage(),
  ),
  GoRoute(
    path: Routes.resetPassword,
    builder: (_, __) => const ResetPasswordPage(),
  ),
]);