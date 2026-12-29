// lib/features/zones/presentation/pages/zone_detail_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../../../shared/demo/demo_farm_data.dart';
import '../../../../shared/demo/demo_zone_data.dart';
import '../../data/zones_providers.dart';
import '../widgets/manual_control_section.dart';
import '../widgets/moisture_chart.dart';
import '../widgets/thresholds_edit_sheet.dart';

class ZoneDetailPage extends ConsumerWidget {
final String zoneId;
const ZoneDetailPage({super.key, required this.zoneId});

@override
Widget build(BuildContext context, WidgetRef ref) {
final zoneAsync = ref.watch(zoneDetailProvider(zoneId));

return zoneAsync.when(
loading: () => Scaffold(
appBar: AppBar(title: const Text('المنطقة')),
body: const Center(child: CircularProgressIndicator()),
),
error: (e, _) => Scaffold(
appBar: AppBar(title: const Text('المنطقة')),
body: Center(child: Text('خطأ: $e')),
),
data: (zone) {
if (zone == null) {
return Scaffold(
appBar: AppBar(title: const Text('المنطقة')),
body: const Center(child: Text('المنطقة غير موجودة')),
);
}
return _ZoneDetailBody(zone: zone);
},
);
}
}

class _ZoneDetailBody extends StatelessWidget {
final DemoZoneDetail zone;
const _ZoneDetailBody({required this.zone});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final statusColor =
zone.isHealthy ? AppColors.success : AppColors.warning;

return Scaffold(
appBar: AppBar(
title: Text(zone.displayName, style: theme.textTheme.titleMedium),
centerTitle: false,
),
body: SafeArea(
child: ListView(
padding: const EdgeInsets.all(16),
children: [
Row(
children: [
Container(
padding: const EdgeInsets.symmetric(
horizontal: 12,
vertical: 6,
),
decoration: BoxDecoration(
color: statusColor.withValues(alpha: 0.15),
borderRadius: BorderRadius.circular(20),
),
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
Icon(
zone.isHealthy ? Icons.check_circle : Icons.warning,
color: statusColor,
size: 16,
),
const SizedBox(width: 6),
Text(
zone.isHealthy
? 'تعمل بصورة طبيعية'
    : 'تحتاج إلى مراجعة',
style: TextStyle(
color: statusColor,
fontWeight: FontWeight.w600,
),
),
],
),
),
const Spacer(),
Text(
zone.lastReadingAt,
style: theme.textTheme.bodySmall?.copyWith(
color: AppColors.muted,
),
),
],
),
const SizedBox(height: 16),
Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: AppColors.outline),
),
child: Row(
crossAxisAlignment: CrossAxisAlignment.center,
 children: [
Expanded(
flex: 3,
child: Column(
children: [
_StatusRow(
icon: Icons.science_outlined,
iconColor: AppColors.primary,
label: 'ملوحة التربة',
value:
'${zone.ecStatus} (${zone.ec.toStringAsFixed(1)})',
),
_StatusRow(
icon: Icons.waves,
iconColor: AppColors.water,
label: 'تدفق الماء',
value: zone.flowStatus,
),
_StatusRow(
icon: Icons.precision_manufacturing_outlined,
iconColor: AppColors.primary,
label: 'مضخة الري',
value: zone.pumpState,
showDivider: false,
),
],
),
),
const SizedBox(width: 12),
Expanded(
flex: 2,
child: _MoistureGauge(value: zone.moisture),
),
],
),
),
const SizedBox(height: 12),
_InfoCard(
icon: Icons.settings_input_component_outlined,
iconColor: AppColors.primary,
title: 'صمام ${zone.id.replaceAll('_', ' ').toUpperCase()}',
subtitle: zone.valveState,
),
const SizedBox(height: 12),
_ThresholdsCard(
zoneId: zone.id,
zoneName: zone.displayName,
start: zone.moistureStart,
stop: zone.moistureStop,
),
const SizedBox(height: 12),
ManualControlSection(zone: zone),
const SizedBox(height: 12),
_ChartsCard(zoneId: zone.id),
const SizedBox(height: 12),
if (zone.lastAlert != null)
_AlertPreviewCard(alert: zone.lastAlert!)
else
Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
),
child: Row(
children: [
const Icon(
Icons.notifications_none,
color: AppColors.muted,
),
const SizedBox(width: 12),
Text(
'لا توجد تنبيهات حديثة',
style: theme.textTheme.bodyMedium?.copyWith(
color: AppColors.muted,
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

class _StatusRow extends StatelessWidget {
final IconData icon;
final Color iconColor;
final String label;
final String value;
final bool showDivider;
const _StatusRow({
required this.icon,
required this.iconColor,
required this.label,
required this.value,
this.showDivider = true,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Column(
children: [
Padding(
padding: const EdgeInsets.symmetric(vertical: 8),
child: Row(
children: [
Container(
width: 40,
height: 40,
 decoration: BoxDecoration(
color: iconColor.withValues(alpha: 0.12),
borderRadius: BorderRadius.circular(10),
),
child: Icon(icon, color: iconColor, size: 22),
),
const SizedBox(width: 10),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(label, style: theme.textTheme.bodySmall),
const SizedBox(height: 2),
Text(
value,
style: theme.textTheme.titleSmall?.copyWith(
color: AppColors.success,
fontWeight: FontWeight.w600,
),
overflow: TextOverflow.ellipsis,
),
],
),
),
const Icon(Icons.chevron_left, color: AppColors.muted, size: 20),
],
),
),
if (showDivider)
const Divider(color: AppColors.outline, height: 1),
],
);
}
}

class _MoistureGauge extends StatelessWidget {
final int value;
const _MoistureGauge({required this.value});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Column(
children: [
SizedBox(
width: 110,
height: 110,
child: Stack(
alignment: Alignment.center,
children: [
SizedBox(
width: 110,
height: 110,
child: CircularProgressIndicator(
value: value / 100,
strokeWidth: 10,
backgroundColor: AppColors.softBlue,
color: AppColors.water,
strokeCap: StrokeCap.round,
),
),
Column(
mainAxisSize: MainAxisSize.min,
children: [
const Icon(Icons.water_drop,
color: AppColors.water, size: 20),
const SizedBox(height: 4),
Text(
'$value%',
style: theme.textTheme.headlineMedium?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
],
),
],
),
),
const SizedBox(height: 8),
Text(
'رطوبة التربة',
style: theme.textTheme.bodySmall,
textAlign: TextAlign.center,
),
Text(
'يتم تحديد قرار الري بعد المعايرة',
style: theme.textTheme.bodySmall?.copyWith(
fontSize: 10,
color: AppColors.muted,
),
textAlign: TextAlign.center,
),
],
);
}
}

class _InfoCard extends StatelessWidget {
final IconData icon;
final Color iconColor;
final String title;
final String subtitle;
const _InfoCard({
required this.icon,
required this.iconColor,
required this.title,
required this.subtitle,
});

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
child: Row(
children: [
Container(
width: 40,
height: 40,
decoration: BoxDecoration(
color: iconColor.withValues(alpha: 0.12),
borderRadius: BorderRadius.circular(10),
 ),
child: Icon(icon, color: iconColor, size: 22),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(title, style: theme.textTheme.titleSmall),
const SizedBox(height: 2),
Row(
children: [
Container(
width: 6,
height: 6,
decoration: const BoxDecoration(
color: AppColors.success,
shape: BoxShape.circle,
),
),
const SizedBox(width: 6),
Expanded(
child: Text(
subtitle,
style: theme.textTheme.bodySmall,
overflow: TextOverflow.ellipsis,
),
),
],
),
],
),
),
const Icon(Icons.chevron_left, color: AppColors.muted, size: 20),
],
),
);
}
}

class _ThresholdsCard extends ConsumerWidget {
final String zoneId;
final String zoneName;
final int start;
final int stop;
const _ThresholdsCard({
required this.zoneId,
required this.zoneName,
required this.start,
required this.stop,
});

@override
Widget build(BuildContext context, WidgetRef ref) {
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
Row(
children: [
const Icon(Icons.tune, color: AppColors.primary, size: 20),
const SizedBox(width: 8),
Text('حدود الرطوبة', style: theme.textTheme.titleSmall),
const Spacer(),
TextButton.icon(
onPressed: () => showThresholdsEditFlow(
context,
ref,
zoneId: zoneId,
zoneName: zoneName,
currentStart: start,
currentStop: stop,
),
icon: const Icon(Icons.edit_outlined, size: 16),
label: const Text('تعديل'),
style: TextButton.styleFrom(
foregroundColor: AppColors.primary,
padding: const EdgeInsets.symmetric(horizontal: 8),
minimumSize: const Size(0, 32),
tapTargetSize: MaterialTapTargetSize.shrinkWrap,
),
),
],
),
const SizedBox(height: 8),
Row(
children: [
Expanded(
child: _ThresholdTile(
label: 'بدء الري',
value: start,
color: AppColors.warning,
icon: Icons.play_arrow_rounded,
),
),
const SizedBox(width: 12),
Expanded(
child: _ThresholdTile(
label: 'إيقاف الري',
value: stop,
color: AppColors.success,
icon: Icons.stop_rounded,
),
),
],
),
],
),
);
}
}

class _ThresholdTile extends StatelessWidget {
final String label;
final int value;
final Color color;
final IconData icon;
const _ThresholdTile({
required this.label,
required this.value,
required this.color,
required this.icon,
});
 @override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: color.withValues(alpha: 0.1),
borderRadius: BorderRadius.circular(12),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Icon(icon, color: color, size: 16),
const SizedBox(width: 4),
Text(label, style: theme.textTheme.bodySmall),
],
),
const SizedBox(height: 4),
Text(
'$value%',
style: theme.textTheme.headlineSmall?.copyWith(
color: color,
fontWeight: FontWeight.bold,
),
),
],
),
);
}
}

class _ChartsCard extends ConsumerStatefulWidget {
final String zoneId;
const _ChartsCard({required this.zoneId});

@override
ConsumerState<_ChartsCard> createState() => _ChartsCardState();
}

class _ChartsCardState extends ConsumerState<_ChartsCard> {
int _tab = 0;

@override
Widget build(BuildContext context) {
final telemetryAsync =
ref.watch(telemetrySeriesProvider(widget.zoneId));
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
Row(
children: [
const Icon(Icons.show_chart, color: AppColors.primary, size: 20),
const SizedBox(width: 8),
Text('سجل رطوبة التربة', style: theme.textTheme.titleSmall),
const Spacer(),
_MiniTab(
label: '24 ساعة',
selected: _tab == 0,
onTap: () => setState(() => _tab = 0),
),
const SizedBox(width: 6),
_MiniTab(
label: '7 أيام',
selected: _tab == 1,
onTap: () => setState(() => _tab = 1),
),
],
),
const SizedBox(height: 12),
SizedBox(
height: 180,
child: telemetryAsync.when(
loading: () =>
const Center(child: CircularProgressIndicator()),
error: (e, _) => Center(child: Text('خطأ: $e')),
data: (telemetry) {
final points = _tab == 0
? telemetry.moisture24h
    : telemetry.moisture7d;
return MoistureChart(points: points, isDaily: _tab == 1);
},
),
),
],
),
);
}
}

class _MiniTab extends StatelessWidget {
final String label;
final bool selected;
final VoidCallback onTap;
const _MiniTab({
required this.label,
required this.selected,
required this.onTap,
});

@override
Widget build(BuildContext context) {
return GestureDetector(
onTap: onTap,
child: Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
decoration: BoxDecoration(
color: selected ? AppColors.primary : AppColors.background,
borderRadius: BorderRadius.circular(8),
border: Border.all(
color: selected ? AppColors.primary : AppColors.outline,
),
),
child: Text(
label,
style: TextStyle(
fontSize: 12,
color: selected ? Colors.white : AppColors.onSurface,
fontWeight: FontWeight.w600,
),
),
),
);
}
}

class _AlertPreviewCard extends StatelessWidget {
final DemoAlertPreview alert;
const _AlertPreviewCard({required this.alert});
 @override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final bg = alert.isCritical ? AppColors.softRed : AppColors.softYellow;
final icon =
alert.isCritical ? Icons.warning_rounded : Icons.info_rounded;
final color = alert.isCritical ? AppColors.critical : AppColors.warning;

return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: bg,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: color.withValues(alpha: 0.3)),
),
child: Row(
children: [
Icon(icon, color: color, size: 28),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
alert.title,
style: theme.textTheme.titleSmall?.copyWith(color: color),
),
const SizedBox(height: 2),
Text(alert.subtitle, style: theme.textTheme.bodySmall),
],
),
),
Icon(Icons.chevron_left, color: color),
],
),
);
}
}