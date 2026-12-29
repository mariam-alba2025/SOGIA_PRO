// test/unit/auth/auth_validators_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/features/auth/domain/auth_validators.dart';

void main() {
  group('AuthValidators.email', () {
    test('null عند بريد صحيح', () {
      expect(AuthValidators.email('farmer@example.com'), isNull);
    });

    test('رسالة عند فراغ', () {
      expect(AuthValidators.email(''), isNotNull);
      expect(AuthValidators.email(null), isNotNull);
      expect(AuthValidators.email('   '), isNotNull);
    });

    test('رسالة عند صيغة خاطئة', () {
      expect(AuthValidators.email('not-an-email'), isNotNull);
      expect(AuthValidators.email('a@b'), isNotNull);
      expect(AuthValidators.email('@example.com'), isNotNull);
    });
  });

  group('AuthValidators.password', () {
    test('null عند كلمة مرور صحيحة', () {
      expect(AuthValidators.password('12345678'), isNull);
      expect(AuthValidators.password('StrongPwd!'), isNull);
    });

    test('رسالة عند فراغ', () {
      expect(AuthValidators.password(''), isNotNull);
      expect(AuthValidators.password(null), isNotNull);
    });

    test('رسالة عند قصر الكلمة', () {
      expect(AuthValidators.password('1234567'), isNotNull);
    });
  });

  group('AuthValidators.name', () {
    test('null عند اسم صحيح', () {
      expect(AuthValidators.name('أحمد'), isNull);
      expect(AuthValidators.name('AB'), isNull);
    });

    test('رسالة عند فراغ', () {
      expect(AuthValidators.name(''), isNotNull);
      expect(AuthValidators.name(null), isNotNull);
    });

    test('رسالة عند اسم قصير جداً', () {
      expect(AuthValidators.name('A'), isNotNull);
    });
  });

  group('AuthValidators.confirmPassword', () {
    test('null عند تطابق', () {
      expect(
        AuthValidators.confirmPassword('12345678', '12345678'),
        isNull,
      );
    });

    test('رسالة عند عدم التطابق', () {
      expect(
        AuthValidators.confirmPassword('12345678', 'different'),
        isNotNull,
      );
    });

    test('رسالة عند فراغ', () {
      expect(AuthValidators.confirmPassword('', '12345678'), isNotNull);
    });
  });
}