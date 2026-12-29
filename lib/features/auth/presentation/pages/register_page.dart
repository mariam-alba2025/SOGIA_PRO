
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/result.dart';
import '../../data/auth_providers.dart';
import '../../domain/auth_validators.dart';
import '../../domain/user.dart';

class RegisterPage extends ConsumerStatefulWidget {
const RegisterPage({super.key});

@override
ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
final _formKey = GlobalKey<FormState>();
final _nameController = TextEditingController();
final _emailController = TextEditingController();
final _passwordController = TextEditingController();
final _confirmController = TextEditingController();

bool _obscure = true;
bool _accepted = false;
bool _loading = false;
String? _error;

@override
void dispose() {
_nameController.dispose();
_emailController.dispose();
_passwordController.dispose();
_confirmController.dispose();
super.dispose();
}

Future<void> _submit() async {
if (!_formKey.currentState!.validate()) return;

setState(() {
_loading = true;
_error = null;
});

final result = await ref.read(registerUseCaseProvider)(
name: _nameController.text,
email: _emailController.text,
password: _passwordController.text,
confirmPassword: _confirmController.text,
acceptedTerms: _accepted,
);

if (!mounted) return;
setState(() => _loading = false);

if (result is Ok<User>) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('تم إنشاء الحساب — يرجى التحقق من البريد'),
),
);
context.go(Routes.login);
} else if (result is Err<User>) {
setState(() => _error = result.failure.message);
}
}

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Scaffold(
appBar: AppBar(title: const Text('إنشاء حساب')),
body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.all(24),
child: Form(
key: _formKey,
child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
TextFormField(
controller: _nameController,
enabled: !_loading,
textInputAction: TextInputAction.next,
validator: AuthValidators.name,
decoration: const InputDecoration(
hintText: 'الاسم',
prefixIcon: Icon(Icons.person_outline),
),
),
const SizedBox(height: 12),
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
obscureText: _obscure,
textInputAction: TextInputAction.next,
validator: AuthValidators.password,
decoration: InputDecoration(
hintText: 'كلمة المرور',
suffixIcon: IconButton(
icon: Icon(
_obscure
? Icons.visibility_outlined
    : Icons.visibility_off_outlined,
),
onPressed: () => setState(() => _obscure = !_obscure),
),
),
),
const SizedBox(height: 12),
TextFormField(
controller: _confirmController,
enabled: !_loading,
obscureText: _obscure,
textInputAction: TextInputAction.done,
validator: (v) => AuthValidators.confirmPassword(
v,
_passwordController.text,
),
decoration: const InputDecoration(
hintText: 'تأكيد كلمة المرور',
prefixIcon: Icon(Icons.lock_outline),
),
),
const SizedBox(height: 8),
CheckboxListTile(
contentPadding: EdgeInsets.zero,
value: _accepted,
onChanged:
_loading ? null : (v) => setState(() => _accepted = v ?? false),
title: const Text('أوافق على شروط الاستخدام'),
),
if (_error != null) ...[
Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softRed,
borderRadius: BorderRadius.circular(8),
),
child: Text(
_error!,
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
    : const Text('إنشاء الحساب'),
),
const SizedBox(height: 8),
TextButton(
onPressed: _loading ? null : () => context.go(Routes.login),
child: Text(
'لديك حساب؟ سجّل الدخول',
style: theme.textTheme.bodyMedium,
),
),
],
),
),
),
),
);
}
}