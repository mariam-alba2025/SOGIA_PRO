 // lib/features/notifications/presentation/pages/notification_settings_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../../../core/notifications/notification_event.dart';
import '../../../../core/notifications/notifications_providers.dart';

class NotificationSettingsPage extends ConsumerWidget {
const NotificationSettingsPage({super.key});

@override
Widget build(BuildContext context, WidgetRef ref) {
final prefs = ref.watch(notificationPreferencesProvider);
final notifier = ref.read(notificationPreferencesProvider.notifier);
final theme = Theme.of(context);
final notificationService = ref.read(devNotificationServiceProvider);

return Scaffold(
appBar: AppBar(title: const Text('إعدادات الإشعارات')),
body: SafeArea(
child: ListView(
padding: const EdgeInsets.all(16),
children: [
Text('درجات التنبيه', style: theme.textTheme.titleSmall),
const SizedBox(height: 8),
Container(
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
),
child: Column(
children: [
SwitchListTile(
secondary: const Icon(
Icons.error_outline,
color: AppColors.critical,
),
title: const Text('حرج'),
subtitle: const Text('تنبيهات السلامة والخلل الحرج'),
value: prefs.critical,
onChanged: (v) => notifier.setCritical(v),
),
const Divider(height: 1),
SwitchListTile(
secondary: const Icon(
Icons.warning_amber_rounded,
color: AppColors.warning,
),
title: const Text('تحذير'),
subtitle: const Text(
'قراءات شاذة، بطارية منخفضة، انقطاع اتصال',
),
value: prefs.warning,
onChanged: (v) => notifier.setWarning(v),
),
const Divider(height: 1),
SwitchListTile(
secondary: const Icon(
Icons.info_outline,
color: AppColors.water,
),
title: const Text('معلوماتي'),
subtitle: const Text('بدء/توقف الري، تغيير إعدادات'),
value: prefs.info,
onChanged: (v) => notifier.setInfo(v),
),
],
),
),
const SizedBox(height: 24),
Text('اختبار الإشعارات', style: theme.textTheme.titleSmall),
const SizedBox(height: 8),
Text(
'اضغط زراً لإرسال إشعار تجريبي. الإشعار يظهر فقط إذا كانت درجته مسموحة.',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted, height: 1.5),
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _TestButton(
label: 'حرج',
color: AppColors.critical,
onTap: () => notificationService.show(NotificationEvent(
title: 'إشعار تجريبي — حرج',
body: 'هذا اختبار لدرجة الحرِج.',
severity: NotificationSeverity.critical,
timestamp: DateTime.now().toUtc(),
 )),
),
),
const SizedBox(width: 8),
Expanded(
child: _TestButton(
label: 'تحذير',
color: AppColors.warning,
onTap: () => notificationService.show(NotificationEvent(
title: 'إشعار تجريبي — تحذير',
body: 'هذا اختبار لدرجة التحذير.',
severity: NotificationSeverity.warning,
timestamp: DateTime.now().toUtc(),
)),
),
),
const SizedBox(width: 8),
Expanded(
child: _TestButton(
label: 'معلوماتي',
color: AppColors.water,
onTap: () => notificationService.show(NotificationEvent(
title: 'إشعار تجريبي — معلوماتي',
body: 'هذا اختبار للدرجة المعلوماتية.',
severity: NotificationSeverity.info,
timestamp: DateTime.now().toUtc(),
)),
),
),
],
),
const SizedBox(height: 24),
Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softBlue,
borderRadius: BorderRadius.circular(12),
border: Border.all(
color: AppColors.water.withValues(alpha: 0.3),
),
),
child: Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Icon(
Icons.info_outline,
size: 18,
color: AppColors.water,
),
const SizedBox(width: 8),
Expanded(
child: Text(
'في الوضع التجريبي تظهر الإشعارات كـ SnackBar داخل التطبيق. '
'عند ربط Firebase Cloud Messaging، ستصل كإشعارات نظام.',
style: theme.textTheme.bodySmall?.copyWith(height: 1.6),
),
),
],
),
),
],
),
),
);
}
}

class _TestButton extends StatelessWidget {
final String label;
final Color color;
final VoidCallback onTap;
const _TestButton({
required this.label,
required this.color,
required this.onTap,
});

@override
Widget build(BuildContext context) {
return OutlinedButton(
onPressed: onTap,
style: OutlinedButton.styleFrom(
foregroundColor: color,
side: BorderSide(color: color),
padding: const EdgeInsets.symmetric(vertical: 12),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
child: Text(label),
);
}
}