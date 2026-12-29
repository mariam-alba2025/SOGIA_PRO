// lib/features/auth/data/auth_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/demo/demo_auth_repository.dart';
import '../domain/auth_repository.dart';
import '../domain/usecases/login_usecase.dart';
import '../domain/usecases/register_usecase.dart';

/// المستودع المستخدم حالياً. يُستبدل بـ API repository في مرحلة لاحقة.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return DemoAuthRepository();
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(ref.watch(authRepositoryProvider));
});