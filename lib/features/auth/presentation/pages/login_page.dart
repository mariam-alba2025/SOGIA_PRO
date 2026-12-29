 // lib/features/auth/presentation/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/strings_ar.dart';
import '../../../../app/router/routes.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/result.dart';
import '../../data/auth_providers.dart';
import '../../domain/auth_validators.dart';
import '../../domain/user.dart';
import '../auth_state.dart';

/// شاشة تسجيل الدخول (تصميم مبدئي مستخلص من النموذج الأولي).
class LoginPage extends ConsumerStatefulWidget {
const LoginPage({super.key});

@override
ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
final _formKey = GlobalKey<FormState>();
final _emailController = TextEditingController();
final _passwordController = TextEditingController();

bool _obscurePassword = true;
bool _rememberMe = true;
bool _loading = false;
String? _errorMessage;

@override
void dispose() {
_emailController.dispose();
_passwordController.dispose();
super.dispose();
}

Future<void> _submit() async {
if (!_formKey.currentState!.validate()) return;

setState(() {
_loading = true;
_errorMessage = null;
});

final useCase = ref.read(loginUseCaseProvider);
final result = await useCase(
email: _emailController.text,
password: _passwordController.text,
);

if (!mounted) return;

setState(() => _loading = false);

if (result is Ok<User>) {
ref.read(authStateProvider.notifier).signIn(result.value);
if (mounted) context.go(Routes.dashboard);
} else if (result is Err<User>) {
setState(() => _errorMessage = result.failure.message);
}
}

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Scaffold(
body: SafeArea(
child: Center(
child: SingleChildScrollView(
padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
child: Form(
key: _formKey,
child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Icon(
Icons.water_drop,
size: 72,
color: AppColors.primary,
),
const SizedBox(height: 16),
Text(
StringsAr.appName,
textAlign: TextAlign.center,
style: theme.textTheme.displayLarge?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 4),
Text(
'حلول ذكية لري أكثر كفاءة',
textAlign: TextAlign.center,
style: theme.textTheme.bodyMedium?.copyWith(
color: AppColors.muted,
),
),
const SizedBox(height: 48),
Text(
'مرحباً بك في نظام ${StringsAr.appName}',
textAlign: TextAlign.center,
style: theme.textTheme.titleLarge,
),
const SizedBox(height: 24),
TextFormField(
controller: _emailController,
enabled: !_loading,
keyboardType: TextInputType.emailAddress,
textInputAction: TextInputAction.next,
validator: AuthValidators.email,
decoration: const InputDecoration(
hintText: 'البريد الإلكتروني',
prefixIcon: Icon(Icons.email_outlined),
),
),
const SizedBox(height: 12),
TextFormField(
controller: _passwordController,
enabled: !_loading,
obscureText: _obscurePassword,
textInputAction: TextInputAction.done,
validator: AuthValidators.password,
onFieldSubmitted: (_) => _submit(),
decoration: InputDecoration(
hintText: 'كلمة المرور',
prefixIcon: const Icon(Icons.lock_outline),
suffixIcon: IconButton(
icon: Icon(
_obscurePassword
? Icons.visibility_outlined
    : Icons.visibility_off_outlined,
),
onPressed: () {
setState(() => _obscurePassword = !_obscurePassword);
},
),
),
),
const SizedBox(height: 4),
Row(
children: [
Checkbox(
value: _rememberMe,
onChanged: _loading
? null
    : (v) => setState(() => _rememberMe = v ?? false),
),
const Text('تذكر تسجيل الدخول'),
],
),
if (_errorMessage != null) ...[
Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softRed,
borderRadius: BorderRadius.circular(8),
),
child: Text(
_errorMessage!,
style: const TextStyle(color: AppColors.critical),
),
),
const SizedBox(height: 12),
],
ElevatedButton(
onPressed: _loading ? null : _submit,
child: _loading
? const SizedBox(
height: 20,
width: 20,
child: CircularProgressIndicator(
strokeWidth: 2,
color: Colors.white,
),
)
    : const Text('تسجيل الدخول'),
),
const SizedBox(height: 8),
TextButton(
onPressed: _loading
? null
    : () => context.push(Routes.forgotPassword),
child: const Text('نسيت كلمة المرور؟'),
),
TextButton(
onPressed: _loading
? null
    : () => context.push(Routes.register),
child: const Text('ليس لديك حساب؟ أنشئ حساباً'),
),
],
),
),
),
),
),
);
}
}