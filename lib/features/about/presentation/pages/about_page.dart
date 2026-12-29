 // lib/features/about/presentation/pages/about_page.dart
import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../app/theme/colors.dart';

class AboutPage extends StatelessWidget {
const AboutPage({super.key});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Scaffold(
appBar: AppBar(title: const Text('عن النظام')),
body: SafeArea(
child: ListView(
padding: const EdgeInsets.all(16),
children: [
Center(
child: Column(
children: [
const Icon(Icons.water_drop, size: 72, color: AppColors.primary),
const SizedBox(height: 8),
Text(
AppConstants.appName,
style: theme.textTheme.displayMedium?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 4),
Text(
'إدارة ذكية للمزرعة',
style: theme.textTheme.bodyMedium
    ?.copyWith(color: AppColors.muted),
),
const SizedBox(height: 8),
Text(
'الإصدار ${AppConstants.appVersion}',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
],
),
),
const SizedBox(height: 24),
_Section(
icon: Icons.description_outlined,
title: 'وصف سُقيا',
body:
'سُقيا تطبيق لإدارة ومراقبة والتحكم في مزرعة ذكية. يتصل بوحدة تحكم ESP32 '
'لاستقبال بيانات الحساسات وتنفيذ أوامر الري، مع دعم أربع مناطق ري مستقلة. '
'يعمل النظام محلياً حتى عند انقطاع الإنترنت (Offline-First)، '
'ويوفّر مراقبة الرطوبة والملوحة والتدفق ومستوى الخزان وحالة الطاقة.',
),
_Section(
icon: Icons.flag_outlined,
title: 'أهداف المشروع',
body:
'• ترشيد استهلاك المياه عبر ري ذكي مبني على قراءات رطوبة التربة.\n'
'• تمكين المزارع من المراقبة والتحكم عن بُعد.\n'
'• توفير تنبيهات مبكرة للمشكلات قبل تفاقمها.\n'
'• ضمان سلامة المضخة والخزان عبر حماية محلية مستقلة عن التطبيق.',
),
_Section(
icon: Icons.groups_outlined,
title: 'فريق التطوير',
body:
'مشروع تخرج — فريق تطوير تطبيق سُقيا.\n'
'للتواصل: (يُضاف لاحقاً)',
),
_Section(
icon: Icons.copyright_outlined,
title: 'حقوق المشروع',
body:
'© ${AppConstants.appVersion.isEmpty ? "" : "2026"} سُقيا.\n'
'جميع الحقوق محفوظة لفريق المشروع.',
),
const SizedBox(height: 16),
Center(
child: Text(
'صُنع في اليمن',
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

class _Section extends StatelessWidget {
final IconData icon;
final String title;
final String body;
const _Section({
required this.icon,
required this.title,
required this.body,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
margin: const EdgeInsets.only(bottom: 12),
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
 color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Icon(icon, color: AppColors.primary, size: 20),
const SizedBox(width: 8),
Text(
title,
style: theme.textTheme.titleSmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
],
),
const SizedBox(height: 8),
Text(
body,
style: theme.textTheme.bodyMedium?.copyWith(height: 1.7),
),
],
),
);
}
}