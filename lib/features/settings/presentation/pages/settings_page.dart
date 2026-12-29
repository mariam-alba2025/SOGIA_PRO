 // lib/features/settings/presentation/pages/settings_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/constants/app_constants.dart';

class SettingsPage extends StatelessWidget {
const SettingsPage({super.key});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Scaffold(
appBar: AppBar(title: const Text('الإعدادات')),
body: SafeArea(
child: ListView(
padding: const EdgeInsets.all(16),
children: [
_SectionTitle('المزرعة'),
_SettingsCard(
items: [
_SettingsTile(
icon: Icons.agriculture_outlined,
title: 'اسم المزرعة',
subtitle: 'مزرعة سُقيا التجريبية',
badge: 'للتعديل في المرحلة 8',
),
_SettingsTile(
icon: Icons.location_on_outlined,
title: 'موقع المزرعة',
subtitle: 'غير محدد بعد',
badge: 'للتعديل في المرحلة 8',
),
],
),
const SizedBox(height: 16),
_SectionTitle('الحساب والاتصال'),
_SettingsCard(
items: [
_SettingsTile(
icon: Icons.person_outline,
title: 'إعدادات الحساب',
subtitle: 'الملف الشخصي وكلمة المرور',
onTap: () => context.push(Routes.profile),
),
_SettingsTile(
icon: Icons.notifications_outlined,
title: 'إعدادات الإشعارات',
subtitle: 'تفضيلات التنبيهات',
onTap: () => context.push(Routes.notificationSettings),
),
_SettingsTile(
icon: Icons.wifi_outlined,
title: 'إعدادات الاتصال',
subtitle: 'حالة ESP32 والخادم',
badge: 'قريباً — المرحلة 10',
),
],
),
const SizedBox(height: 16),
_SectionTitle('معلومات التطبيق'),
_SettingsCard(
items: [
_SettingsTile(
icon: Icons.help_outline,
title: 'المساعدة والإرشادات',
subtitle: 'كيفية الاستخدام والأسئلة الشائعة',
onTap: () => context.push(Routes.help),
),
_SettingsTile(
icon: Icons.info_outline,
title: 'عن النظام',
subtitle: 'وصف سُقيا وفريق التطوير',
onTap: () => context.push(Routes.about),
),
_SettingsTile(
icon: Icons.verified_outlined,
title: 'إصدار التطبيق',
subtitle: AppConstants.appVersion,
showChevron: false,
),
],
),
const SizedBox(height: 24),
Center(
child: Text(
'سُقيا — ${AppConstants.appVersion}',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
),
],
),
),
);
}
}

class _SectionTitle extends StatelessWidget {
final String text;
const _SectionTitle(this.text);

@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.only(bottom: 8, right: 4),
child: Text(
text,
style: Theme.of(context).textTheme.titleSmall?.copyWith(
color: AppColors.muted,
fontWeight: FontWeight.w600,
),
),
);
}
}

class _SettingsCard extends StatelessWidget {
final List<_SettingsTile> items;
const _SettingsCard({required this.items});
  @override
Widget build(BuildContext context) {
return Container(
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
),
child: Column(
children: [
for (var i = 0; i < items.length; i++) ...[
items[i],
if (i < items.length - 1)
const Divider(height: 1, color: AppColors.outline),
],
],
),
);
}
}

class _SettingsTile extends StatelessWidget {
final IconData icon;
final String title;
final String subtitle;
final String? badge;
final VoidCallback? onTap;
final bool showChevron;

const _SettingsTile({
required this.icon,
required this.title,
required this.subtitle,
this.badge,
this.onTap,
this.showChevron = true,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return InkWell(
onTap: onTap,
child: Padding(
padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
child: Row(
children: [
Container(
width: 40,
height: 40,
decoration: BoxDecoration(
color: AppColors.primary.withValues(alpha: 0.1),
borderRadius: BorderRadius.circular(10),
),
child: Icon(icon, color: AppColors.primary, size: 22),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(title, style: theme.textTheme.titleSmall),
const SizedBox(height: 2),
Text(
subtitle,
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
],
),
),
if (badge != null)
Container(
padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
decoration: BoxDecoration(
color: AppColors.softYellow,
borderRadius: BorderRadius.circular(8),
),
child: Text(
badge!,
style: const TextStyle(
fontSize: 10,
color: AppColors.warning,
fontWeight: FontWeight.w600,
),
),
),
if (showChevron && onTap != null)
const Padding(
padding: EdgeInsets.only(right: 4),
child: Icon(Icons.chevron_left, color: AppColors.muted, size: 20),
),
],
),
),
);
}
}