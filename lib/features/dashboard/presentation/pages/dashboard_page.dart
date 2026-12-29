 // lib/features/dashboard/presentation/pages/dashboard_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/zone_ids.dart';
import '../../../../app/router/routes.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/domain/command_status.dart';
import '../../../../core/result.dart';
import '../../../../shared/demo/demo_farm_data.dart';
import '../../../auth/presentation/auth_state.dart';
import '../../../emergency/data/emergency_providers.dart';
import '../../../weather/data/weather_providers.dart';
import '../../../weather/domain/weather_snapshot.dart';
import '../../../zones/data/commands_providers.dart';
import '../../../zones/data/zones_providers.dart';
import '../../../zones/domain/command.dart';
import '../../../../core/shared_widgets/connection_badge.dart';

class DashboardPage extends ConsumerWidget {
const DashboardPage({super.key});

@override
Widget build(BuildContext context, WidgetRef ref) {
final user = ref.watch(authStateProvider);
final data = ref.watch(demoDashboardProvider);
final emergencyAsync = ref.watch(emergencyActiveProvider);
final emergencyActive = emergencyAsync.maybeWhen(
data: (v) => v,
orElse: () => false,
);
final farmerName = user?.name ?? 'المزارع';

return Scaffold(
body: SafeArea(
bottom: false,
child: ListView(
padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
children: [
_TopBar(farmerName: farmerName),
const SizedBox(height: 16),
_SystemStatusCard(
healthy: data.systemHealthy,
emergencyActive: emergencyActive,
),
const SizedBox(height: 12),
const _EmergencySection(),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _EnergyCard(
percent: data.batteryPercent,
charging: data.solarCharging,
),
),
const SizedBox(width: 12),
Expanded(
child: _TankCard(
percent: data.tankPercent,
safe: data.tankSafe,
),
),
],
),
const SizedBox(height: 12),
const _WeatherCard(),
const SizedBox(height: 24),
const _SectionHeader(
title: 'المناطق',
icon: Icons.location_on_outlined,
),
const SizedBox(height: 12),
_ZoneGrid(zones: data.zones),
const SizedBox(height: 24),
_SectionHeader(
title: 'التنبيهات الحديثة',
icon: Icons.notifications_outlined,
onSeeAll: () => context.go(Routes.alerts),
),
const SizedBox(height: 12),
_RecentAlertCard(alert: data.recentAlert),
],
),
),
);
}
}

// ─── Emergency Section ───────────────────────────────
class _EmergencySection extends ConsumerWidget {
const _EmergencySection();

@override
Widget build(BuildContext context, WidgetRef ref) {
final async = ref.watch(emergencyActiveProvider);
return async.when(
loading: () => const SizedBox.shrink(),
error: (_, __) => const SizedBox.shrink(),
data: (isActive) => isActive
? _EmergencyActiveBanner(onResume: () => _handleResume(context, ref))
    : _EmergencyStopButton(onStop: () => _handleStop(context, ref)),
);
}

Future<void> _handleStop(BuildContext context, WidgetRef ref) async {
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
 title: const Text('إيقاف الطوارئ الشامل'),
content: const Text(
'سيؤدي هذا إلى إيقاف الري في المناطق الأربع فوراً.\n\n'
'لن يعود النظام للتشغيل التلقائي حتى تضغط "استئناف الري" '
'وتتحقق شروط السلامة.',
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
child: const Text('تأكيد إيقاف الطوارئ'),
),
],
),
);
if (confirmed != true || !context.mounted) return;

await _sendEmergencyCommand(
context,
ref,
Command.emergencyStop(),
'تم تفعيل إيقاف الطوارئ',
);
}

Future<void> _handleResume(BuildContext context, WidgetRef ref) async {
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تأكيد استئناف الري'),
content: const Text(
'سيتحقق ESP32 من شروط السلامة أولاً (مثل مستوى الخزان).\n\n'
'إذا كانت الشروط سليمة، تعود المناطق إلى الوضع التلقائي — '
'لن تعمل المضخات فوراً، بل يُعاد تقييم كل منطقة وفق رطوبتها.',
),
actions: [
TextButton(
onPressed: () => Navigator.of(ctx).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
onPressed: () => Navigator.of(ctx).pop(true),
child: const Text('تأكيد الاستئناف'),
),
],
),
);
if (confirmed != true || !context.mounted) return;

await _sendEmergencyCommand(
context,
ref,
Command.emergencyResume(),
'تم استئناف النظام',
);
}

Future<void> _sendEmergencyCommand(
BuildContext context,
WidgetRef ref,
Command cmd,
String successMsg,
) async {
final messenger = ScaffoldMessenger.of(context);
final service = ref.read(commandServiceProvider);

try {
final result = await service.send(cmd);
if (!context.mounted) return;

switch (result) {
case Ok(:final value):
if (value.status == CommandStatus.executed) {
ref.invalidate(emergencyActiveProvider);
ref.invalidate(zonesSummaryProvider);
for (final zoneId in ZoneIds.all) {
ref.invalidate(zoneDetailProvider(zoneId));
}
messenger.showSnackBar(SnackBar(
content: Text(successMsg),
backgroundColor: AppColors.success,
));
} else if (value.status == CommandStatus.rejected) {
messenger.showSnackBar(SnackBar(
content: Text('رفض الأمر: ${value.reason ?? "سبب غير معروف"}'),
backgroundColor: AppColors.critical,
));
} else {
messenger.showSnackBar(const SnackBar(
content: Text('لم يصل تأكيد التنفيذ من ESP32'),
backgroundColor: AppColors.warning,
));
}
break;
case Err(:final failure):
messenger.showSnackBar(SnackBar(
content: Text(failure.message),
backgroundColor: AppColors.critical,
));
break;
}
} catch (e) {
messenger.showSnackBar(SnackBar(
content: Text('خطأ غير متوقع: $e'),
backgroundColor: AppColors.critical,
));
}
}
}

class _EmergencyStopButton extends StatelessWidget {
final VoidCallback onStop;
const _EmergencyStopButton({required this.onStop});

@override
Widget build(BuildContext context) {
return SizedBox(
width: double.infinity,
child: OutlinedButton.icon(
onPressed: onStop,
icon: const Icon(Icons.warning_amber_rounded, size: 20),
label: const Text('إيقاف طوارئ'),
style: OutlinedButton.styleFrom(
minimumSize: const Size.fromHeight(48),
foregroundColor: AppColors.critical,
side: const BorderSide(color: AppColors.critical, width: 1.5),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
),
);
}
}

class _EmergencyActiveBanner extends StatelessWidget {
final VoidCallback onResume;
const _EmergencyActiveBanner({required this.onResume});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
color: AppColors.softRed,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.critical.withValues(alpha: 0.4)),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(Icons.warning_rounded,
color: AppColors.critical, size: 24),
const SizedBox(width: 8),
Expanded(
child: Text(
'الطوارئ نشطة',
style: theme.textTheme.titleSmall?.copyWith(
color: AppColors.critical,
fontWeight: FontWeight.bold,
),
),
),
],
),
const SizedBox(height: 6),
Text(
'الري موقوف في جميع المناطق. اضغط "استئناف الري" للعودة للوضع التلقائي.',
style: theme.textTheme.bodySmall?.copyWith(height: 1.5),
),
const SizedBox(height: 12),
SizedBox(
width: double.infinity,
child: ElevatedButton.icon(
onPressed: onResume,
icon: const Icon(Icons.play_circle_outline, size: 20),
label: const Text('استئناف الري'),
style: ElevatedButton.styleFrom(
backgroundColor: AppColors.success,
minimumSize: const Size.fromHeight(46),
),
),
),
],
),
);
}
}

// ─── Top bar ─────────────────────────────────────────
class _TopBar extends StatelessWidget {
final String farmerName;
const _TopBar({required this.farmerName});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Row(
children: [
Expanded(
child: Row(
children: [
const Icon(Icons.eco, color: AppColors.primary, size: 22),
const SizedBox(width: 6),
Expanded(
child: Text(
'مرحباً، $farmerName',
style: theme.textTheme.titleLarge?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
overflow: TextOverflow.ellipsis,
),
),
],
),
),
 const ConnectionBadge(),
 const SizedBox(width: 8),
 IconButton(
  tooltip: 'التقارير',
  icon: const Icon(Icons.bar_chart_rounded, color: AppColors.primary),
  onPressed: () => context.push(Routes.reports),
 ),
 Column(
crossAxisAlignment: CrossAxisAlignment.end,
children: [
Text(
'سُقيا',
style: theme.textTheme.titleMedium?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
Text(
'ري أذكى .. لمحاصيل أفضل',
style: theme.textTheme.bodySmall?.copyWith(
color: AppColors.muted,
fontSize: 10,
),
),
],
),
],
);
}
}
// ─── System status ───────────────────────────────────
class _SystemStatusCard extends StatelessWidget {
final bool healthy;
final bool emergencyActive;
const _SystemStatusCard({
required this.healthy,
required this.emergencyActive,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final statusText = emergencyActive
? 'الطوارئ نشطة — الري موقوف'
    : (healthy ? 'يعمل بصورة طبيعية' : 'يوجد خلل — راجع التنبيهات');
final statusIcon = emergencyActive
? Icons.warning_rounded
    : (healthy ? Icons.check_circle : Icons.error);

return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.centerRight,
end: Alignment.centerLeft,
colors: emergencyActive
? [AppColors.critical, const Color(0xFFA32222)]
    : [AppColors.primary, AppColors.primaryDark],
),
borderRadius: BorderRadius.circular(16),
),
child: Row(
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Icon(statusIcon, color: Colors.white, size: 22),
const SizedBox(width: 8),
Text(
'حالة نظام سُقيا',
style: theme.textTheme.titleMedium?.copyWith(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),
],
),
const SizedBox(height: 4),
Text(
statusText,
style: theme.textTheme.bodyMedium?.copyWith(
color: Colors.white70,
),
),
const SizedBox(height: 12),
const Row(
children: [
Icon(Icons.memory, color: Colors.white70, size: 14),
SizedBox(width: 4),
Text(
'ESP32',
style: TextStyle(color: Colors.white70, fontSize: 11),
),
SizedBox(width: 12),
Icon(Icons.wifi, color: Colors.white70, size: 14),
SizedBox(width: 4),
Text(
'متصل محلياً',
style: TextStyle(color: Colors.white70, fontSize: 11),
),
],
),
],
),
),
const Icon(Icons.spa, color: Colors.white24, size: 80),
],
),
);
}
}

// ─── Energy card ─────────────────────────────────────
class _EnergyCard extends StatelessWidget {
final int percent;
final bool charging;
const _EnergyCard({required this.percent, required this.charging});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softGreen,
borderRadius: BorderRadius.circular(16),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(Icons.wb_sunny_outlined,
color: AppColors.warning, size: 18),
const SizedBox(width: 6),
Expanded(
child: Text(
'الطاقة الشمسية',
style: theme.textTheme.bodySmall,
overflow: TextOverflow.ellipsis,
),
 ),
],
),
const SizedBox(height: 8),
ClipRRect(
borderRadius: BorderRadius.circular(4),
child: LinearProgressIndicator(
value: percent / 100,
minHeight: 6,
backgroundColor: Colors.white,
color: AppColors.success,
),
),
const SizedBox(height: 8),
Text(
'$percent%',
style: theme.textTheme.titleLarge?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
Text(
charging ? 'الشحن مستمر' : 'الشحن متوقف',
style: theme.textTheme.bodySmall?.copyWith(
color: charging ? AppColors.success : AppColors.muted,
),
),
],
),
);
}
}

// ─── Tank card ───────────────────────────────────────
class _TankCard extends StatelessWidget {
final int percent;
final bool safe;
const _TankCard({required this.percent, required this.safe});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softBlue,
borderRadius: BorderRadius.circular(16),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(Icons.water_drop_outlined,
color: AppColors.water, size: 18),
const SizedBox(width: 6),
Expanded(
child: Text(
'مستوى الخزان',
style: theme.textTheme.bodySmall,
overflow: TextOverflow.ellipsis,
),
),
],
),
const SizedBox(height: 8),
ClipRRect(
borderRadius: BorderRadius.circular(4),
child: LinearProgressIndicator(
value: percent / 100,
minHeight: 6,
backgroundColor: Colors.white,
color: AppColors.water,
),
),
const SizedBox(height: 8),
Text(
'$percent%',
style: theme.textTheme.titleLarge?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
Row(
children: [
Icon(
safe ? Icons.check_circle : Icons.warning,
size: 12,
color: safe ? AppColors.success : AppColors.warning,
),
const SizedBox(width: 4),
Text(
safe ? 'المستوى آمن' : 'تحذير',
style: theme.textTheme.bodySmall?.copyWith(
color: safe ? AppColors.success : AppColors.warning,
),
),
],
),
],
),
);
}
}

// ─── Weather card ────────────────────────────────────
class _WeatherCard extends ConsumerWidget {
const _WeatherCard();

@override
Widget build(BuildContext context, WidgetRef ref) {
final async = ref.watch(weatherProvider);

return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.softBlue,
borderRadius: BorderRadius.circular(16),
),
child: async.when(
loading: () => _loadingState(context),
error: (_, __) => _unavailableState(context, ref, 'غير متاح حالياً'),
data: (snap) {
if (snap.isStale) {
return _unavailableState(context, ref, 'بيانات قديمة');
}
return _dataState(context, snap);
},
),
);
}
 Widget _loadingState(BuildContext context) {
final theme = Theme.of(context);
return Row(
children: [
const SizedBox(
height: 56,
width: 56,
child: Center(
child: SizedBox(
height: 24,
width: 24,
child: CircularProgressIndicator(strokeWidth: 2),
),
),
),
const SizedBox(width: 16),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('الطقس', style: theme.textTheme.bodySmall),
const SizedBox(height: 4),
Text('جارٍ التحميل...', style: theme.textTheme.bodyMedium),
],
),
),
],
);
}

Widget _unavailableState(
BuildContext context,
WidgetRef ref,
String message,
) {
final theme = Theme.of(context);
return Row(
children: [
const Icon(Icons.cloud_off, size: 56, color: AppColors.muted),
const SizedBox(width: 16),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('الطقس', style: theme.textTheme.bodySmall),
const SizedBox(height: 4),
Text(message, style: theme.textTheme.bodyMedium),
],
),
),
IconButton(
tooltip: 'تحديث',
icon: const Icon(Icons.refresh, color: AppColors.primary),
onPressed: () => ref.invalidate(weatherProvider),
),
],
);
}

Widget _dataState(BuildContext context, WeatherSnapshot snap) {
final theme = Theme.of(context);
return Row(
children: [
const Icon(Icons.wb_sunny, color: AppColors.warning, size: 56),
const SizedBox(width: 16),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('الطقس', style: theme.textTheme.bodySmall),
Text(
'${snap.temperatureC.round()}°',
style: theme.textTheme.displaySmall?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
],
),
),
Column(
crossAxisAlignment: CrossAxisAlignment.end,
children: [
Text(snap.conditionAr, style: theme.textTheme.bodyMedium),
const SizedBox(height: 4),
Text(
'احتمال المطر ${snap.rainChancePercent}%',
style: theme.textTheme.bodySmall,
),
],
),
],
);
}
}

// ─── Section header ──────────────────────────────────
class _SectionHeader extends StatelessWidget {
final String title;
final IconData icon;
final VoidCallback? onSeeAll;
const _SectionHeader({
required this.title,
required this.icon,
this.onSeeAll,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Row(
children: [
Icon(icon, color: AppColors.primary, size: 20),
const SizedBox(width: 8),
Expanded(
child: Text(
title,
style: theme.textTheme.titleMedium?.copyWith(
fontWeight: FontWeight.bold,
),
),
),
if (onSeeAll != null)
TextButton(
onPressed: onSeeAll,
child: const Text('عرض الكل'),
),
],
);
}
}

// ─── Zone grid ───────────────────────────────────────
class _ZoneGrid extends StatelessWidget {
final List<DemoZoneSummary> zones;
const _ZoneGrid({required this.zones});

@override
Widget build(BuildContext context) {
 return Column(
children: [
Row(
children: [
Expanded(
child: _ZoneCard(
zone: zones[0],
onTap: () => context.push(Routes.zoneDetail(zones[0].id)),
),
),
const SizedBox(width: 12),
Expanded(
child: _ZoneCard(
zone: zones[1],
onTap: () => context.push(Routes.zoneDetail(zones[1].id)),
),
),
],
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: _ZoneCard(
zone: zones[2],
onTap: () => context.push(Routes.zoneDetail(zones[2].id)),
),
),
const SizedBox(width: 12),
Expanded(
child: _ZoneCard(
zone: zones[3],
onTap: () => context.push(Routes.zoneDetail(zones[3].id)),
),
),
],
),
],
);
}
}

class _ZoneCard extends StatelessWidget {
final DemoZoneSummary zone;
final VoidCallback? onTap;
const _ZoneCard({required this.zone, this.onTap});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final statusColor =
zone.hasWarning ? AppColors.warning : AppColors.success;

return InkWell(
onTap: onTap,
borderRadius: BorderRadius.circular(16),
child: Container(
padding: const EdgeInsets.all(12),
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
const Icon(Icons.eco, size: 16, color: AppColors.primary),
const SizedBox(width: 4),
Expanded(
child: Text(
zone.displayName,
style: theme.textTheme.titleSmall,
overflow: TextOverflow.ellipsis,
),
),
Container(
padding:
const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
decoration: BoxDecoration(
color: statusColor.withValues(alpha: 0.15),
borderRadius: BorderRadius.circular(8),
),
child: Text(
zone.statusLabel,
style: TextStyle(
fontSize: 10,
color: statusColor,
fontWeight: FontWeight.w600,
),
),
),
],
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(Icons.water_drop_outlined,
size: 12, color: AppColors.muted),
const SizedBox(width: 2),
Text(
'رطوبة التربة',
style: theme.textTheme.bodySmall
    ?.copyWith(fontSize: 10),
),
],
),
const SizedBox(height: 2),
Text(
'${zone.moisture}%',
style: theme.textTheme.titleMedium?.copyWith(
 color: AppColors.water,
fontWeight: FontWeight.bold,
),
),
],
),
),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(Icons.science_outlined,
size: 12, color: AppColors.muted),
const SizedBox(width: 2),
Text(
'EC',
style: theme.textTheme.bodySmall
    ?.copyWith(fontSize: 10),
),
],
),
const SizedBox(height: 2),
Text(
'${zone.ec.toStringAsFixed(1)} dS/m',
style: theme.textTheme.titleSmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
],
),
),
],
),
],
),
),
);
}
}

// ─── Recent alert card ───────────────────────────────
class _RecentAlertCard extends StatelessWidget {
final DemoAlertPreview? alert;
const _RecentAlertCard({required this.alert});

@override
Widget build(BuildContext context) {
if (alert == null) {
return Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: AppColors.outline),
),
child: const Text('لا توجد تنبيهات حديثة'),
);
}

final theme = Theme.of(context);
final bg = alert!.isCritical ? AppColors.softRed : AppColors.softYellow;
final icon =
alert!.isCritical ? Icons.warning_rounded : Icons.info_rounded;
final color = alert!.isCritical ? AppColors.critical : AppColors.warning;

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
alert!.title,
style: theme.textTheme.titleSmall?.copyWith(color: color),
),
const SizedBox(height: 2),
Text(
alert!.subtitle,
style: theme.textTheme.bodySmall,
),
],
),
),
Icon(Icons.chevron_left, color: color),
],
),
);
}
}