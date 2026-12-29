// lib/features/auth/domain/usecases/register_usecase.dart
import '../../../../core/errors/app_failure.dart';
import '../../../../core/result.dart';
import '../auth_repository.dart';
import '../auth_validators.dart';
import '../user.dart';

/// إنشاء حساب مع تحقق محلي قبل نداء المستودع.
class RegisterUseCase {
  final AuthRepository _repo;
  const RegisterUseCase(this._repo);

  Future<Result<User>> call({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required bool acceptedTerms,
  }) async {
    final nameErr = AuthValidators.name(name);
    if (nameErr != null) return Err(ValidationFailure(nameErr));

    final emailErr = AuthValidators.email(email);
    if (emailErr != null) return Err(ValidationFailure(emailErr));

    final pwdErr = AuthValidators.password(password);
    if (pwdErr != null) return Err(ValidationFailure(pwdErr));

    final confirmErr = AuthValidators.confirmPassword(
      confirmPassword,
      password,
    );
    if (confirmErr != null) return Err(ValidationFailure(confirmErr));

    if (!acceptedTerms) {
      return const Err(ValidationFailure('يجب الموافقة على شروط الاستخدام'));
    }

    return _repo.register(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
  }
}