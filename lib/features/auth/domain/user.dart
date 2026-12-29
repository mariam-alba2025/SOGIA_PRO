// lib/features/auth/domain/user.dart

/// المستخدم المُصادَق عليه.
class User {
  final String id;
  final String name;
  final String email;
  final bool emailVerified;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.emailVerified,
  });

  User copyWith({
    String? name,
    String? email,
    bool? emailVerified,
  }) =>
      User(
        id: id,
        name: name ?? this.name,
        email: email ?? this.email,
        emailVerified: emailVerified ?? this.emailVerified,
      );

  @override
  bool operator ==(Object other) =>
      other is User &&
          other.id == id &&
          other.name == name &&
          other.email == email &&
          other.emailVerified == emailVerified;

  @override
  int get hashCode => Object.hash(id, name, email, emailVerified);
}