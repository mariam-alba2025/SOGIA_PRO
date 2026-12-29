// lib/features/auth/domain/usecases/login_usecase.dart
import '../../../../core/errors/app_failure.dart';
import '../../../../core/result.dart';
import '../auth_repository.dart';
import '../auth_validators.dart';
import '../user.dart';

/// دخول مع تحقق محلي قبل نداء الخادم/المستودع.
class LoginUseCase {
  final AuthRepository _repo;
  const LoginUseCase(this._repo);

  Future<Result<User>> call({
    required String email,
    required String password,
  }) async {
    final emailErr = AuthValidators.email(email);
    if (emailErr != null) return Err(ValidationFailure(emailErr));

    final pwdErr = AuthValidators.password(password);
    if (pwdErr != null) return Err(ValidationFailure(pwdErr));

    return _repo.login(email: email.trim(), password: password);
  }
}