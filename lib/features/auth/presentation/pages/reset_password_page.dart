
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/result.dart';
import '../../data/auth_providers.dart';
import '../../domain/auth_validators.dart';

class ResetPasswordPage extends ConsumerStatefulWidget {
const ResetPasswordPage({super.key});

@override
ConsumerState<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
final _formKey = GlobalKey<FormState>();
final _tokenController = TextEditingController();
final _passwordController = TextEditingController();
final _confirmController = TextEditingController();
bool _obscure = true;
bool _loading = false;

@override
void dispose() {
_tokenController.dispose();
_passwordController.dispose();
_confirmController.dispose();
super.dispose();
}

Future<void> _submit() async {
if (!_formKey.currentState!.validate()) return;

setState(() => _loading = true);
final result = await ref.read(authRepositoryProvider).resetPassword(
token: _tokenController.text.trim(),
newPassword: _passwordController.text,
);

if (!mounted) return;
setState(() => _loading = false);

if (result is Ok<void>) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text('تم تعيين كلمة المرور الجديدة')),
);
context.go(Routes.login);
} else if (result is Err<void>) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text(result.failure.message)),
);
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('كلمة مرور جديدة')),
body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.all(24),
child: Form(
key: _formKey,
child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
TextFormField(
controller: _tokenController,
enabled: !_loading,
textInputAction: TextInputAction.next,
validator: (v) =>
(v ?? '').trim().isEmpty ? 'الرمز مطلوب' : null,
decoration: const InputDecoration(
hintText: 'رمز التحقق',
prefixIcon: Icon(Icons.vpn_key_outlined),
),
),
const SizedBox(height: 12),
TextFormField(
controller: _passwordController,
enabled: !_loading,
obscureText: _obscure,
validator: AuthValidators.password,
decoration: InputDecoration(
hintText: 'كلمة المرور الجديدة',
prefixIcon: const Icon(Icons.lock_outline),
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
validator: (v) => AuthValidators.confirmPassword(
v,
_passwordController.text,
),
decoration: const InputDecoration(
hintText: 'تأكيد كلمة المرور',
prefixIcon: Icon(Icons.lock_outline),
),
),
const SizedBox(height: 24),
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
    : const Text('تعيين كلمة المرور'),
),
],
),
),
),
),
);
}
}