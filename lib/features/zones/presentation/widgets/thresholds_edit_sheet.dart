 // lib/features/zones/presentation/widgets/thresholds_edit_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../../../core/domain/command_status.dart';
import '../../../../core/result.dart';
import '../../data/commands_providers.dart';
import '../../data/zones_providers.dart';
import '../../domain/command.dart';

/// تدفّق كامل لتعديل حدود الرطوبة:
/// 1) Sheet لإدخال القيم
/// 2) Dialog تأكيد (قديم + جديد + المنطقة)
/// 3) إرسال الأمر + انتظار ACK
/// 4) SnackBar بالنتيجة
Future<void> showThresholdsEditFlow(
BuildContext context,
WidgetRef ref, {
required String zoneId,
required String zoneName,
required int currentStart,
required int currentStop,
}) async {
// ── 1) Sheet ─────────────────────────────────────────
final newValues = await showModalBottomSheet<({int start, int stop})>(
context: context,
isScrollControlled: true,
backgroundColor: Colors.transparent,
builder: (_) => _ThresholdsEditSheet(
currentStart: currentStart,
currentStop: currentStop,
),
);
if (newValues == null || !context.mounted) return;

// ── 2) Confirmation ──────────────────────────────────
final confirmed = await showDialog<bool>(
context: context,
builder: (ctx) => _ConfirmThresholdsDialog(
zoneName: zoneName,
oldStart: currentStart,
oldStop: currentStop,
newStart: newValues.start,
newStop: newValues.stop,
),
);
if (confirmed != true || !context.mounted) return;

// ── 3) Send command + wait ───────────────────────────
final messenger = ScaffoldMessenger.of(context);
final commandService = ref.read(commandServiceProvider);

try {
final cmd = Command.setMoistureThresholds(
zoneId: zoneId,
start: newValues.start,
stop: newValues.stop,
);
final result = await commandService.send(cmd);
if (!context.mounted) return;

switch (result) {
case Ok(:final value):
if (value.status == CommandStatus.executed) {
ref.invalidate(zoneDetailProvider(zoneId));
ref.invalidate(zonesSummaryProvider);
messenger.showSnackBar(
const SnackBar(
content: Text('تم تحديث الحدود بنجاح'),
backgroundColor: AppColors.success,
),
);
} else if (value.status == CommandStatus.rejected) {
messenger.showSnackBar(
SnackBar(
content: Text('رفض الأمر: ${value.reason ?? "سبب غير معروف"}'),
backgroundColor: AppColors.critical,
),
);
} else {
messenger.showSnackBar(
const SnackBar(
content: Text('لم يصل تأكيد التنفيذ من ESP32'),
backgroundColor: AppColors.warning,
),
);
}
break;
case Err(:final failure):
messenger.showSnackBar(
SnackBar(
content: Text(failure.message),
backgroundColor: AppColors.critical,
),
);
break;
}
} catch (e) {
messenger.showSnackBar(
SnackBar(
content: Text('خطأ غير متوقع: $e'),
backgroundColor: AppColors.critical,
),
);
}
}

// ─── Sheet ─────────────────────────────────────────
class _ThresholdsEditSheet extends StatefulWidget {
final int currentStart;
final int currentStop;
const _ThresholdsEditSheet({
required this.currentStart,
required this.currentStop,
});

@override
State<_ThresholdsEditSheet> createState() => _ThresholdsEditSheetState();
}

class _ThresholdsEditSheetState extends State<_ThresholdsEditSheet> {
final _formKey = GlobalKey<FormState>();
late final TextEditingController _startController;
late final TextEditingController _stopController;
String? _error;
 @override
void initState() {
super.initState();
_startController =
TextEditingController(text: widget.currentStart.toString());
_stopController =
TextEditingController(text: widget.currentStop.toString());
}

@override
void dispose() {
_startController.dispose();
_stopController.dispose();
super.dispose();
}

void _submit() {
setState(() => _error = null);
if (!_formKey.currentState!.validate()) return;

final start = int.parse(_startController.text.trim());
final stop = int.parse(_stopController.text.trim());

if (start >= stop) {
setState(() => _error = 'حد البدء يجب أن يكون أقل من حد الإيقاف');
return;
}

Navigator.of(context).pop((start: start, stop: stop));
}

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final bottomInset = MediaQuery.of(context).viewInsets.bottom;

return Padding(
padding: EdgeInsets.only(bottom: bottomInset),
child: Container(
decoration: const BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
),
child: SafeArea(
top: false,
child: Padding(
padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
child: Form(
key: _formKey,
child: Column(
mainAxisSize: MainAxisSize.min,
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Center(
child: Container(
width: 40,
height: 4,
decoration: BoxDecoration(
color: AppColors.outline,
borderRadius: BorderRadius.circular(2),
),
),
),
const SizedBox(height: 16),
Text(
'تعديل حدود الرطوبة',
style: theme.textTheme.titleLarge,
textAlign: TextAlign.center,
),
const SizedBox(height: 4),
Text(
'0 ≤ حد البدء < حد الإيقاف ≤ 100',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
textAlign: TextAlign.center,
),
const SizedBox(height: 16),
TextFormField(
controller: _startController,
keyboardType: TextInputType.number,
inputFormatters: [FilteringTextInputFormatter.digitsOnly],
validator: (v) {
final n = int.tryParse((v ?? '').trim());
if (n == null) return 'أدخل رقماً صحيحاً';
if (n < 0 || n > 100) return 'القيمة بين 0 و 100';
return null;
},
decoration: const InputDecoration(
labelText: 'حد بدء الري',
hintText: 'مثال: 30',
prefixIcon: Icon(Icons.play_arrow_rounded),
suffixText: '%',
),
),
const SizedBox(height: 12),
TextFormField(
controller: _stopController,
keyboardType: TextInputType.number,
inputFormatters: [FilteringTextInputFormatter.digitsOnly],
validator: (v) {
final n = int.tryParse((v ?? '').trim());
if (n == null) return 'أدخل رقماً صحيحاً';
if (n < 0 || n > 100) return 'القيمة بين 0 و 100';
 return null;
},
decoration: const InputDecoration(
labelText: 'حد إيقاف الري',
hintText: 'مثال: 45',
prefixIcon: Icon(Icons.stop_rounded),
suffixText: '%',
),
),
if (_error != null) ...[
const SizedBox(height: 12),
Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.softRed,
borderRadius: BorderRadius.circular(8),
),
child: Text(
_error!,
style: const TextStyle(color: AppColors.critical),
),
),
],
const SizedBox(height: 16),
Row(
children: [
Expanded(
child: OutlinedButton(
onPressed: () => Navigator.of(context).pop(),
child: const Text('إلغاء'),
),
),
const SizedBox(width: 12),
Expanded(
child: ElevatedButton(
onPressed: _submit,
child: const Text('حفظ'),
),
),
],
),
],
),
),
),
),
),
);
}
}

// ─── Confirmation Dialog ─────────────────────────────
class _ConfirmThresholdsDialog extends StatelessWidget {
final String zoneName;
final int oldStart;
final int oldStop;
final int newStart;
final int newStop;

const _ConfirmThresholdsDialog({
required this.zoneName,
required this.oldStart,
required this.oldStop,
required this.newStart,
required this.newStop,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return AlertDialog(
title: const Text('تأكيد التعديل'),
content: Column(
mainAxisSize: MainAxisSize.min,
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('المنطقة: $zoneName', style: theme.textTheme.bodyMedium),
const SizedBox(height: 12),
_row(theme, 'حد البدء:', '$oldStart%', '$newStart%'),
const SizedBox(height: 4),
_row(theme, 'حد الإيقاف:', '$oldStop%', '$newStop%'),
const SizedBox(height: 12),
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: AppColors.softYellow,
borderRadius: BorderRadius.circular(8),
),
child: Text(
'سيُرسل التعديل إلى ESP32. لن يُطبَّق قبل تأكيد التنفيذ.',
style: theme.textTheme.bodySmall,
),
),
],
),
actions: [
TextButton(
onPressed: () => Navigator.of(context).pop(false),
child: const Text('إلغاء'),
),
ElevatedButton(
onPressed: () => Navigator.of(context).pop(true),
child: const Text('تأكيد'),
),
],
);
}

Widget _row(ThemeData theme, String label, String oldV, String newV) {
return Row(
children: [
SizedBox(
width: 80,
child: Text(label, style: theme.textTheme.bodySmall),
),
Text(
oldV,
style: theme.textTheme.bodyMedium?.copyWith(
color: AppColors.muted,
decoration: TextDecoration.lineThrough,
 ),
),
const Padding(
padding: EdgeInsets.symmetric(horizontal: 8),
child: Icon(Icons.arrow_left, size: 16, color: AppColors.muted),
),
Text(
newV,
style: theme.textTheme.bodyMedium?.copyWith(
color: AppColors.primary,
fontWeight: FontWeight.bold,
),
),
],
);
}
}