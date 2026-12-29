// lib/features/alerts/presentation/widgets/alert_detail_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../data/alerts_providers.dart';
import '../../domain/alert.dart';
import 'alert_card.dart';

Future<void> showAlertDetailSheet(BuildContext context, Alert alert) {
return showModalBottomSheet<void>(
context: context,
isScrollControlled: true,
backgroundColor: Colors.transparent,
builder: (_) => _AlertDetailSheet(alert: alert),
);
}

class _AlertDetailSheet extends ConsumerStatefulWidget {
final Alert alert;
const _AlertDetailSheet({required this.alert});

@override
ConsumerState<_AlertDetailSheet> createState() => _AlertDetailSheetState();
}

class _AlertDetailSheetState extends ConsumerState<_AlertDetailSheet> {
late Alert _current;
bool _busy = false;

@override
void initState() {
super.initState();
_current = widget.alert;
}

Future<void> _runAction(Future<void> Function() action) async {
setState(() => _busy = true);
final container = ProviderScope.containerOf(context, listen: false);
try {
await action();
container.invalidate(alertsListProvider);
final list = await container.read(alertsListProvider.future);
if (mounted) {
final updated = list.where((a) => a.id == _current.id).toList();
if (updated.isNotEmpty) {
setState(() => _current = updated.first);
}
}
} catch (e) {
if (mounted) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text('فشل: $e')),
);
}
} finally {
if (mounted) setState(() => _busy = false);
}
}

Future<void> _markReviewed() => _runAction(
() => ref.read(alertServiceProvider).markReviewed(_current.id),
);

Future<void> _markResolved() => _runAction(
() => ref.read(alertServiceProvider).markResolved(_current.id),
);

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final colors = alertColorsFor(_current.severity);

return DraggableScrollableSheet(
initialChildSize: 0.65,
maxChildSize: 0.92,
minChildSize: 0.4,
builder: (_, controller) => Container(
decoration: const BoxDecoration(
color: AppColors.surface,
borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
),
child: ListView(
controller: controller,
padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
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
Row(
children: [
Container(
width: 48,
height: 48,
decoration: BoxDecoration(
color: colors.bg,
borderRadius: BorderRadius.circular(12),
),
child: Icon(colors.icon, color: colors.fg, size: 26),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
severityLabelAr(_current.severity),
style: theme.textTheme.bodySmall
    ?.copyWith(color: colors.fg),
),
const SizedBox(height: 2),
Text(_current.title, style: theme.textTheme.titleLarge),
],
),
),
],
),
const SizedBox(height: 16),
Text(_current.description, style: theme.textTheme.bodyMedium),
const SizedBox(height: 20),
if (_current.cause != null) ...[
_SectionTitle('السبب'),
_InfoBox(text: _current.cause!),
const SizedBox(height: 12),
],
_SectionTitle('الإجراء المقترح'),
_InfoBox(text: _current.suggestedAction),
const SizedBox(height: 12),
_SectionTitle('معلومات إضافية'),
_InfoBox(
text: [
if (_current.zoneId != null)
'المنطقة: ${_current.zoneId!.replaceAll('_', ' ').toUpperCase()}',
'التكرار: ×${_current.repeatCount}',
'وقت الحدوث: ${_formatDateTime(_current.createdAt)}',
'آخر ظهور: ${_formatDateTime(_current.lastSeenAt)}',
'الحالة: ${_current.isResolved ? "تم حله" : (_current.isReviewed ? "تمت مراجعته" : "جديد")}',
].join('\n'),
),
const SizedBox(height: 20),
_buildActions(theme),
],
),
),
);
}

Widget _buildActions(ThemeData theme) {
if (_current.isResolved) {
return Container(
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
color: AppColors.softGreen,
borderRadius: BorderRadius.circular(12),
border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
),
child: Row(
children: [
const Icon(Icons.check_circle, color: AppColors.success),
const SizedBox(width: 10),
Expanded(
child: Text(
'تم حل هذا التنبيه',
style: theme.textTheme.titleSmall?.copyWith(
color: AppColors.success,
),
),
),
],
),
);
}

return Column(
children: [
if (!_current.isReviewed)
SizedBox(
width: double.infinity,
child: OutlinedButton.icon(
onPressed: _busy ? null : _markReviewed,
icon: const Icon(Icons.visibility_outlined),
label: const Text('تمت المراجعة'),
style: OutlinedButton.styleFrom(
minimumSize: const Size.fromHeight(48),
foregroundColor: AppColors.primary,
side: const BorderSide(color: AppColors.primary),
),
),
),
if (!_current.isReviewed) const SizedBox(height: 10),
SizedBox(
width: double.infinity,
child: ElevatedButton.icon(
onPressed: _busy ? null : _markResolved,
icon: _busy
? const SizedBox(
height: 16,
width: 16,
child: CircularProgressIndicator(
strokeWidth: 2,
color: Colors.white,
),
)
    : const Icon(Icons.check_circle_outline),
label: const Text('تم الحل'),
style: ElevatedButton.styleFrom(
backgroundColor: AppColors.success,
minimumSize: const Size.fromHeight(48),
),
),
),
],
);
}
}

class _SectionTitle extends StatelessWidget {
final String text;
const _SectionTitle(this.text);

@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.only(bottom: 8),
child: Text(text, style: Theme.of(context).textTheme.titleSmall),
);
}
}

class _InfoBox extends StatelessWidget {
final String text;
const _InfoBox({required this.text});
 @override
Widget build(BuildContext context) {
return Container(
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: AppColors.background,
borderRadius: BorderRadius.circular(12),
border: Border.all(color: AppColors.outline),
),
child: Text(
text,
style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.7),
),
);
}
}

String _formatDateTime(DateTime dt) {
final y = dt.year.toString().padLeft(4, '0');
final m = dt.month.toString().padLeft(2, '0');
final d = dt.day.toString().padLeft(2, '0');
final hh = dt.hour.toString().padLeft(2, '0');
final mm = dt.minute.toString().padLeft(2, '0');
return '$y-$m-$d $hh:$mm';
}