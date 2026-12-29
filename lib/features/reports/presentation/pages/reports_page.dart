 // lib/features/reports/presentation/pages/reports_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../../../shared/demo/demo_reports_data.dart';

class ReportsPage extends ConsumerStatefulWidget {
const ReportsPage({super.key});

@override
ConsumerState<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends ConsumerState<ReportsPage>
with SingleTickerProviderStateMixin {
late final TabController _tabController;

@override
void initState() {
super.initState();
_tabController = TabController(length: 4, vsync: this);
}

@override
void dispose() {
_tabController.dispose();
super.dispose();
}

@override
Widget build(BuildContext context) {
final data = ref.watch(demoReportsProvider);

return Scaffold(
appBar: AppBar(
title: const Text('التقارير والإحصائيات'),
bottom: TabBar(
controller: _tabController,
labelColor: AppColors.primary,
unselectedLabelColor: AppColors.muted,
indicatorColor: AppColors.primary,
isScrollable: true,
tabs: const [
Tab(text: 'رطوبة التربة'),
Tab(text: 'ملوحة EC'),
Tab(text: 'التدفق'),
Tab(text: 'المقارنة'),
],
),
),
body: SafeArea(
child: TabBarView(
controller: _tabController,
children: [
_MoistureTab(data: data),
_EcTab(data: data),
_FlowTab(data: data),
_CompareTab(data: data),
],
),
),
);
}
}

// ─── تبويب رطوبة التربة ─────────────────────────────
class _MoistureTab extends StatelessWidget {
final DemoReportsData data;
const _MoistureTab({required this.data});

@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
_MetricCard(metric: data.moistureWeek),
const SizedBox(height: 12),
_MetricCard(metric: data.moistureMonth),
const SizedBox(height: 16),
const _NoteBanner(
text:
'التقارير تعرض قراءات الحساسات فقط. لا تتضمن تقارير استهلاك المياه باللترات (وفق القسم 1.3 من الوثيقة).',
),
],
);
}
}

// ─── تبويب الملوحة ───────────────────────────────────
class _EcTab extends StatelessWidget {
final DemoReportsData data;
const _EcTab({required this.data});

@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
_MetricCard(metric: data.ecWeek),
const SizedBox(height: 16),
const _NoteBanner(
text:
'حساس EC للقياس والتنبيه فقط. لا توجد مضخة تسميد ولا أوامر تسميد.',
),
],
);
}
}

// ─── تبويب التدفق ────────────────────────────────────
class _FlowTab extends StatelessWidget {
final DemoReportsData data;
const _FlowTab({required this.data});

@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
_MetricCard(metric: data.flowWeek),
const SizedBox(height: 16),
const _NoteBanner(
text:
'حساس التدفق يُستخدم لمراقبة وجود التدفق واكتشاف التشغيل دون تدفق. لا تُعرض تقارير استهلاك باللترات.',
),
],
);
}
}

// ─── تبويب المقارنة ─────────────────────────────────
class _CompareTab extends StatelessWidget {
final DemoReportsData data;
const _CompareTab({required this.data});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return ListView(
padding: const EdgeInsets.all(16),
 children: [
Text(
'مقارنة المناطق الأربع',
style: theme.textTheme.titleMedium?.copyWith(
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 12),
...data.zonesCompare.map((z) => Padding(
padding: const EdgeInsets.only(bottom: 12),
child: _ZoneCompareCard(zone: z),
)),
const SizedBox(height: 16),
Text(
'ملخص التنبيهات',
style: theme.textTheme.titleMedium?.copyWith(
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _AlertsStat(
label: 'حرج',
count: data.alertsSummary.criticalCount,
color: AppColors.critical,
icon: Icons.error_rounded,
),
),
const SizedBox(width: 12),
Expanded(
child: _AlertsStat(
label: 'تحذير',
count: data.alertsSummary.warningCount,
color: AppColors.warning,
icon: Icons.warning_rounded,
),
),
],
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _AlertsStat(
label: 'معلوماتي',
count: data.alertsSummary.infoCount,
color: AppColors.water,
icon: Icons.info_rounded,
),
),
const SizedBox(width: 12),
Expanded(
child: _AlertsStat(
label: 'تم حله',
count: data.alertsSummary.resolvedCount,
color: AppColors.success,
icon: Icons.check_circle,
),
),
],
),
],
);
}
}

// ─── بطاقة مؤشّر ────────────────────────────────────
class _MetricCard extends StatelessWidget {
final DemoMetricSummary metric;
const _MetricCard({required this.metric});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
metric.title,
style: theme.textTheme.titleSmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
const SizedBox(height: 12),
Text(
metric.avgValue,
style: theme.textTheme.headlineMedium?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _MiniMetric(
label: 'الأدنى',
value: metric.minValue,
color: AppColors.critical,
),
),
const SizedBox(width: 12),
Expanded(
child: _MiniMetric(
label: 'الأعلى',
value: metric.maxValue,
color: AppColors.success,
),
),
],
),
const SizedBox(height: 12),
Row(
children: [
Text(
metric.trend,
style: theme.textTheme.titleMedium?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
 ),
),
const SizedBox(width: 6),
Expanded(
child: Text(
metric.trendNote,
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
),
],
),
],
),
);
}
}

class _MiniMetric extends StatelessWidget {
final String label;
final String value;
final Color color;
const _MiniMetric({
required this.label,
required this.value,
required this.color,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: color.withValues(alpha: 0.08),
borderRadius: BorderRadius.circular(10),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(label, style: theme.textTheme.bodySmall),
const SizedBox(height: 2),
Text(
value,
style: theme.textTheme.titleSmall
    ?.copyWith(color: color, fontWeight: FontWeight.bold),
),
],
),
);
}
}

// ─── بطاقة مقارنة منطقة ─────────────────────────────
class _ZoneCompareCard extends StatelessWidget {
final DemoZoneCompare zone;
const _ZoneCompareCard({required this.zone});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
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
const Icon(Icons.eco, color: AppColors.primary, size: 18),
const SizedBox(width: 6),
Text(
zone.displayName,
style: theme.textTheme.titleSmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
const Spacer(),
Row(
children: [
const Icon(Icons.waves,
size: 14, color: AppColors.success),
const SizedBox(width: 4),
Text(
zone.flowStatus,
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.success),
),
],
),
],
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _CompareBar(
label: 'رطوبة',
value: zone.moistureAvg.toDouble(),
unit: '%',
max: 100,
color: AppColors.water,
),
),
const SizedBox(width: 12),
Expanded(
child: _CompareBar(
label: 'EC',
value: zone.ecAvg,
unit: 'dS/m',
max: 3.0,
color: AppColors.primary,
),
),
],
),
],
),
);
}
}

class _CompareBar extends StatelessWidget {
final String label;
final double value;
final String unit;
final double max;
final Color color;
const _CompareBar({
required this.label,
required this.value,
required this.unit,
required this.max,
required this.color,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
 final ratio = (value / max).clamp(0.0, 1.0);
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Text(label, style: theme.textTheme.bodySmall),
const Spacer(),
Text(
'${value.toStringAsFixed(unit == '%' ? 0 : 1)} $unit',
style: theme.textTheme.bodySmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
],
),
const SizedBox(height: 4),
ClipRRect(
borderRadius: BorderRadius.circular(4),
child: LinearProgressIndicator(
value: ratio,
minHeight: 6,
backgroundColor: color.withValues(alpha: 0.12),
color: color,
),
),
],
);
}
}

// ─── إحصاء تنبيهات ──────────────────────────────────
class _AlertsStat extends StatelessWidget {
final String label;
final int count;
final Color color;
final IconData icon;
const _AlertsStat({
required this.label,
required this.count,
required this.color,
required this.icon,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
color: color.withValues(alpha: 0.08),
borderRadius: BorderRadius.circular(14),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Icon(icon, size: 18, color: color),
const SizedBox(width: 6),
Text(label, style: theme.textTheme.bodySmall),
],
),
const SizedBox(height: 6),
Text(
'$count',
style: theme.textTheme.headlineMedium
    ?.copyWith(color: color, fontWeight: FontWeight.bold),
),
],
),
);
}
}

// ─── شريط ملاحظة ────────────────────────────────────
class _NoteBanner extends StatelessWidget {
final String text;
const _NoteBanner({required this.text});

@override
Widget build(BuildContext context) {
return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softBlue,
borderRadius: BorderRadius.circular(12),
border: Border.all(color: AppColors.water.withValues(alpha: 0.3)),
),
child: Row(
children: [
const Icon(Icons.info_outline, color: AppColors.water, size: 18),
const SizedBox(width: 8),
Expanded(
child: Text(
text,
style: Theme.of(context)
    .textTheme
    .bodySmall
    ?.copyWith(height: 1.5),
),
),
],
),
);
}
}