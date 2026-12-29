 // lib/features/auth/presentation/pages/profile_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/result.dart';
import '../../data/auth_providers.dart';
import '../../domain/user.dart';
import '../auth_state.dart';

class ProfilePage extends ConsumerStatefulWidget {
const ProfilePage({super.key});

@override
ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
User? _user;
bool _loading = true;

@override
void initState() {
super.initState();
_loadUser();
}

Future<void> _loadUser() async {
final result = await ref.read(authRepositoryProvider).getCurrentUser();
if (!mounted) return;
setState(() {
_loading = false;
if (result is Ok<User?>) {
_user = result.value;
}
});
}

Future<void> _editName() async {
if (_user == null) return;
final controller = TextEditingController(text: _user!.name);
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تعديل الاسم'),
content: TextField(
controller: controller,
decoration: const InputDecoration(hintText: 'الاسم'),
),
actions: [
TextButton(
onPressed: () => Navigator.of(ctx).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
onPressed: () => Navigator.of(ctx).pop(true),
child: const Text('حفظ'),
),
],
),
);
if (confirmed != true || !mounted) return;

final result = await ref
    .read(authRepositoryProvider)
    .updateProfile(name: controller.text.trim());
if (!mounted) return;
if (result is Ok<User>) {
setState(() => _user = result.value);
_snack('تم تحديث الاسم');
} else if (result is Err<User>) {
_snack(result.failure.message);
}
}

Future<void> _changePassword() async {
final currentCtrl = TextEditingController();
final newCtrl = TextEditingController();
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تغيير كلمة المرور'),
content: Column(
mainAxisSize: MainAxisSize.min,
children: [
TextField(
controller: currentCtrl,
obscureText: true,
decoration: const InputDecoration(
hintText: 'كلمة المرور الحالية',
),
),
const SizedBox(height: 12),
TextField(
controller: newCtrl,
obscureText: true,
decoration: const InputDecoration(
hintText: 'كلمة المرور الجديدة',
),
),
],
),
actions: [
TextButton(
onPressed: () => Navigator.of(ctx).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
onPressed: () => Navigator.of(ctx).pop(true),
child: const Text('تغيير'),
),
],
),
);
if (confirmed != true || !mounted) return;

final result = await ref.read(authRepositoryProvider).changePassword(
currentPassword: currentCtrl.text,
newPassword: newCtrl.text,
);
if (!mounted) return;
if (result is Ok<void>) {
_snack('تم تغيير كلمة المرور');
} else if (result is Err<void>) {
_snack(result.failure.message);
}
}

Future<void> _deleteAccount() async {
 final pwdCtrl = TextEditingController();
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('حذف الحساب'),
content: Column(
mainAxisSize: MainAxisSize.min,
children: [
const Text(
'لا يمكن التراجع عن هذه العملية. أدخل كلمة المرور للتأكيد.',
),
const SizedBox(height: 12),
TextField(
controller: pwdCtrl,
obscureText: true,
decoration: const InputDecoration(hintText: 'كلمة المرور'),
),
],
),
actions: [
TextButton(
onPressed: () => Navigator.of(ctx).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
style: ElevatedButton.styleFrom(
backgroundColor: AppColors.critical,
),
onPressed: () => Navigator.of(ctx).pop(true),
child: const Text('حذف'),
),
],
),
);
if (confirmed != true || !mounted) return;

final result = await ref
    .read(authRepositoryProvider)
    .deleteAccount(password: pwdCtrl.text);
if (!mounted) return;
if (result is Ok<void>) {
await ref.read(authStateProvider.notifier).signOut();
if (!mounted) return;
context.go(Routes.login);
} else if (result is Err<void>) {
_snack(result.failure.message);
}
}

Future<void> _logout() async {
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تسجيل الخروج'),
content: const Text('هل تريد تسجيل الخروج؟'),
actions: [
TextButton(
onPressed: () => Navigator.of(ctx).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
onPressed: () => Navigator.of(ctx).pop(true),
child: const Text('تسجيل الخروج'),
),
],
),
);
if (confirmed != true || !mounted) return;

await ref.read(authStateProvider.notifier).signOut();
if (!mounted) return;
context.go(Routes.login);
}

void _snack(String msg) {
ScaffoldMessenger.of(context)
..hideCurrentSnackBar()
..showSnackBar(SnackBar(content: Text(msg)));
}

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
if (_loading) {
return const Scaffold(body: Center(child: CircularProgressIndicator()));
}
if (_user == null) {
return Scaffold(
appBar: AppBar(title: const Text('الملف الشخصي')),
body: const Center(child: Text('لا توجد جلسة نشطة')),
);
}

final user = _user!;
final initial = user.name.isNotEmpty ? user.name[0] : '؟';

return Scaffold(
appBar: AppBar(title: const Text('الملف الشخصي')),
body: SafeArea(
child: ListView(
padding: const EdgeInsets.all(16),
children: [
Center(
child: Column(
children: [
CircleAvatar(
radius: 40,
backgroundColor: AppColors.primary,
child: Text(
initial,
style: const TextStyle(
fontSize: 32,
color: Colors.white,
fontWeight: FontWeight.bold,
),
),
),
const SizedBox(height: 12),
Text(user.name, style: theme.textTheme.titleLarge),
const SizedBox(height: 4),
Text(
user.email,
style: theme.textTheme.bodyMedium
 ?.copyWith(color: AppColors.muted),
),
],
),
),
const SizedBox(height: 20),
Card(
child: Column(
children: [
ListTile(
leading: const Icon(Icons.person_outline),
title: const Text('تعديل الاسم'),
trailing: const Icon(Icons.chevron_left),
onTap: _editName,
),
const Divider(height: 1),
ListTile(
leading: const Icon(Icons.lock_outline),
title: const Text('تغيير كلمة المرور'),
trailing: const Icon(Icons.chevron_left),
onTap: _changePassword,
),
const Divider(height: 1),
ListTile(
leading: const Icon(Icons.settings_outlined),
title: const Text('الإعدادات'),
trailing: const Icon(Icons.chevron_left),
onTap: () => context.push(Routes.settings),
),
],
),
),
const SizedBox(height: 12),
Card(
child: ListTile(
leading: const Icon(Icons.logout, color: AppColors.critical),
title: const Text(
'تسجيل الخروج',
style: TextStyle(color: AppColors.critical),
),
onTap: _logout,
),
),
const SizedBox(height: 12),
Card(
child: ListTile(
leading:
const Icon(Icons.delete_forever, color: AppColors.critical),
title: const Text(
'حذف الحساب',
style: TextStyle(color: AppColors.critical),
),
onTap: _deleteAccount,
),
),
],
),
),
);
}
}