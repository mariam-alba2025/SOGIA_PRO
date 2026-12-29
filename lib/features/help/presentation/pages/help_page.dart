 // lib/features/help/presentation/pages/help_page.dart
import 'package:flutter/material.dart';

import '../../../../app/theme/colors.dart';

class HelpPage extends StatelessWidget {
const HelpPage({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('المساعدة والإرشادات')),
body: SafeArea(
child: ListView(
padding: const EdgeInsets.all(16),
children: const [
_HelpSection(
icon: Icons.rocket_launch_outlined,
title: 'كيفية استخدام النظام',
content:
'سُقيا يعمل تلقائياً بشكل افتراضي. عند انخفاض رطوبة التربة في أي منطقة إلى حد بدء الري، يبدأ ESP32 دورة ري تلقائية حتى بلوغ حد الإيقاف. يمكنك التدخل يدوياً من صفحة المنطقة لتشغيل الري أو إيقافه، مع الالتزام بشروط السلامة.',
),
_HelpSection(
icon: Icons.water_drop_outlined,
title: 'أوضاع الري',
content:
'• التلقائي: النظام يقرّر بناءً على رطوبة التربة.\n'
'• اليدوي: المزارع يشغّل الري من التطبيق. يستمر حتى بلوغ حد الإيقاف.\n'
'• الإيقاف اليدوي: المزارع يوقف الدورة، ويُعلَّق التلقائي حتى استئناف صريح.\n'
'• الطوارئ: إيقاف شامل لكل المناطق حتى استئناف آمن.\n'
'لا يوجد مؤقّت زمني للري — القرار يعتمد على الرطوبة فقط.',
),
_HelpSection(
icon: Icons.sensors_outlined,
title: 'الحساسات',
content:
'• حساس رطوبة التربة لكل منطقة.\n'
'• حساس EC لقياس ملوحة التربة (للتنبيه فقط، لا توجد مضخة تسميد).\n'
'• حساس التدفق لكشف التشغيل دون تدفق والتدفق الشاذ.\n'
'• حساس مستوى الخزان لمنع التشغيل عند المستوى الحرج.',
),
_HelpSection(
icon: Icons.notifications_outlined,
title: 'التنبيهات',
content:
'التنبيهات على ثلاث درجات:\n'
'• حرج (أحمر): انخفاض الخزان، تشغيل دون تدفق، خلل مؤكد.\n'
'• تحذير (برتقالي): ارتفاع EC، انخفاض البطارية، قراءة شاذة.\n'
'• معلوماتي (أزرق): بدء/توقف الري، تغيير إعدادات.\n'
'مراجعة التنبيه لا تعني حله. التنبيه الحرِج لا يُخفى بمجرد فتحه.',
),
_HelpSection(
icon: Icons.wifi_off_outlined,
title: 'التعامل مع انقطاع الاتصال',
content:
'عند انقطاع الإنترنت، يستمر ESP32 في تنفيذ قواعد الري والحماية محلياً. '
'يعرض التطبيق حالة «غير متصل» ووقت آخر قراءة حتى لا تظن البيانات مباشرة. '
'لا تعتبر التطبيق مصدراً لقرارات السلامة — تلك مسؤولية ESP32 المحلية.',
),
_HelpSection(
icon: Icons.build_outlined,
title: 'المشكلات الشائعة',
content:
'• «لم يصل تأكيد» بعد أمر تحكم: تحقق من الاتصال. لا تعتبر الأمر ناجحاً قبل ACK من ESP32.\n'
'• بيانات قديمة: تحقق من وقت آخر قراءة في أعلى الشاشة.\n'
'• رفض أمر تشغيل: قد يكون الخزان منخفضاً أو هناك خلل سلامة — راجع التنبيهات.',
),
],
),
),
);
}
}

class _HelpSection extends StatelessWidget {
final IconData icon;
final String title;
final String content;
const _HelpSection({
required this.icon,
required this.title,
required this.content,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
margin: const EdgeInsets.only(bottom: 12),
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
 ),
child: Theme(
data: theme.copyWith(dividerColor: Colors.transparent),
child: ExpansionTile(
leading: Container(
width: 40,
height: 40,
decoration: BoxDecoration(
color: AppColors.primary.withValues(alpha: 0.1),
borderRadius: BorderRadius.circular(10),
),
child: Icon(icon, color: AppColors.primary, size: 22),
),
title: Text(
title,
style: theme.textTheme.titleSmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
iconColor: AppColors.primary,
collapsedIconColor: AppColors.muted,
childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
expandedCrossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
content,
style: theme.textTheme.bodyMedium?.copyWith(height: 1.7),
),
],
),
),
);
}
}