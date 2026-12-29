 // lib/features/zones/presentation/widgets/manual_control_section.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../../../core/domain/command_status.dart';
import '../../../../core/result.dart';
import '../../../../shared/demo/demo_zone_data.dart';
import '../../data/commands_providers.dart';
import '../../data/zones_providers.dart';
import '../../domain/command.dart';

/// قسم «التحكم بالري» في صفحة المنطقة — أزرار يدوية ديناميكية.
class ManualControlSection extends ConsumerWidget {
final DemoZoneDetail zone;
const ManualControlSection({super.key, required this.zone});

@override
Widget build(BuildContext context, WidgetRef ref) {
final theme = Theme.of(context);
final isRunning = zone.isPumpRunning || zone.isManualRunning;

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
const Icon(Icons.control_point, color: AppColors.primary, size: 20),
const SizedBox(width: 8),
Text('التحكم بالري', style: theme.textTheme.titleSmall),
],
),
const SizedBox(height: 12),
if (isRunning)
_ControlButton(
icon: Icons.stop_circle_outlined,
label: 'إيقاف الري',
color: AppColors.critical,
onTap: () => _handleStop(context, ref),
)
else ...[
if (zone.isSuspendedByUser) ...[
_ControlButton(
icon: Icons.play_circle_outline,
label: 'استئناف التحكم التلقائي',
color: AppColors.primary,
onTap: () => _handleResume(context, ref),
),
const SizedBox(height: 8),
],
_ControlButton(
icon: Icons.water_drop_outlined,
label: 'بدء الري يدوياً',
color: AppColors.water,
onTap: () => _handleStart(context, ref),
),
],
],
),
);
}

Future<void> _handleStart(BuildContext context, WidgetRef ref) async {
final confirmed = await _showStartDialog(context);
if (confirmed != true || !context.mounted) return;
await _sendCommand(
context,
ref,
Command.startIrrigation(zone.id),
'تم بدء الري يدوياً',
);
}

Future<void> _handleStop(BuildContext context, WidgetRef ref) async {
final confirmed = await _showStopDialog(context);
if (confirmed != true || !context.mounted) return;
await _sendCommand(
context,
ref,
Command.stopIrrigation(zone.id),
'تم إيقاف الري',
);
}

Future<void> _handleResume(BuildContext context, WidgetRef ref) async {
final confirmed = await _showResumeDialog(context);
if (confirmed != true || !context.mounted) return;
await _sendCommand(
context,
ref,
Command.resumeAuto(zone.id),
'تم استئناف التحكم التلقائي',
);
}

Future<void> _sendCommand(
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
ref.invalidate(zoneDetailProvider(zone.id));
 ref.invalidate(zonesSummaryProvider);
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

Future<bool?> _showStartDialog(BuildContext context) {
final theme = Theme.of(context);
final needsWarning = zone.moisture >= zone.moistureStart;

return showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تأكيد بدء الري'),
content: Column(
mainAxisSize: MainAxisSize.min,
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('المنطقة: ${zone.displayName}',
style: theme.textTheme.bodyMedium),
const SizedBox(height: 8),
Text('الرطوبة الحالية: ${zone.moisture}%',
style: theme.textTheme.bodyMedium),
Text('حد بدء الري: ${zone.moistureStart}%',
style: theme.textTheme.bodyMedium),
Text('حد إيقاف الري: ${zone.moistureStop}%',
style: theme.textTheme.bodyMedium),
if (needsWarning) ...[
const SizedBox(height: 12),
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: AppColors.softYellow,
borderRadius: BorderRadius.circular(8),
),
child: Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Icon(Icons.warning_amber_rounded,
color: AppColors.warning, size: 20),
const SizedBox(width: 8),
Expanded(
child: Text(
'التربة لا تحتاج للري حالياً (${zone.moisture}% ≥ حد البدء ${zone.moistureStart}%). '
'الري اليدوي سيستمر حتى بلوغ حد الإيقاف ${zone.moistureStop}%.',
style: theme.textTheme.bodySmall?.copyWith(height: 1.6),
),
),
],
),
),
],
],
),
actions: [
TextButton(
onPressed: () => Navigator.of(ctx).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
onPressed: () => Navigator.of(ctx).pop(true),
child: const Text('تأكيد التشغيل'),
),
],
),
);
}

Future<bool?> _showStopDialog(BuildContext context) {
return showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تأكيد إيقاف الري'),
content: Text(
'سيتم إيقاف الري في ${zone.displayName} فوراً، وسيُعلَّق التحكم التلقائي '
'لهذه المنطقة حتى تضغط «استئناف التحكم التلقائي».',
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
child: const Text('تأكيد الإيقاف'),
),
],
),
);
}

Future<bool?> _showResumeDialog(BuildContext context) {
return showDialog<bool>(
context: context,
builder: (ctx) => AlertDialog(
title: const Text('تأكيد الاستئناف'),
content: Text(
'ستعود ${zone.displayName} إلى التحكم التلقائي. لن تشتغل المضخة فوراً — '
'يقرّر ESP32 ما إذا كانت المنطقة تحتاج للري بناءً على الرطوبة الحالية.',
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
}
}

class _ControlButton extends StatelessWidget {
final IconData icon;
final String label;
final Color color;
final VoidCallback onTap;
const _ControlButton({
required this.icon,
required this.label,
required this.color,
required this.onTap,
});

@override
Widget build(BuildContext context) {
return SizedBox(
width: double.infinity,
child: OutlinedButton.icon(
onPressed: onTap,
icon: Icon(icon, size: 20),
label: Text(label),
style: OutlinedButton.styleFrom(
minimumSize: const Size.fromHeight(48),
foregroundColor: color,
side: BorderSide(color: color, width: 1.5),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
),
);
}
}