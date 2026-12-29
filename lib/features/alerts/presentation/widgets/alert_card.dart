 // lib/features/alerts/presentation/widgets/alert_card.dart
import 'package:flutter/material.dart';

import '../../../../app/theme/colors.dart';
import '../../domain/alert.dart';

class AlertCard extends StatelessWidget {
final Alert alert;
final VoidCallback? onTap;
const AlertCard({super.key, required this.alert, this.onTap});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final colors = alertColorsFor(alert.severity);

return InkWell(
onTap: onTap,
borderRadius: BorderRadius.circular(16),
child: Container(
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
Container(
width: 40,
height: 40,
decoration: BoxDecoration(
color: colors.bg,
borderRadius: BorderRadius.circular(12),
),
child: Icon(colors.icon, color: colors.fg, size: 22),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
alert.title,
style: theme.textTheme.titleSmall
    ?.copyWith(fontWeight: FontWeight.bold),
),
const SizedBox(height: 2),
Text(
relativeTimeAr(alert.lastSeenAt),
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
],
),
),
_SeverityPill(severity: alert.severity),
],
),
const SizedBox(height: 10),
Text(
alert.description,
style: theme.textTheme.bodyMedium,
maxLines: 2,
overflow: TextOverflow.ellipsis,
),
const SizedBox(height: 8),
Row(
children: [
if (alert.zoneId != null) ...[
const Icon(Icons.location_on_outlined,
size: 14, color: AppColors.muted),
const SizedBox(width: 2),
Text(
alert.zoneId!.replaceAll('_', ' ').toUpperCase(),
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
const SizedBox(width: 12),
],
if (alert.isReviewed) ...[
const Icon(Icons.check_circle_outline,
size: 14, color: AppColors.muted),
const SizedBox(width: 2),
Text(
'تمت مراجعته',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
],
if (alert.isResolved) ...[
const SizedBox(width: 12),
const Icon(Icons.check_circle,
size: 14, color: AppColors.success),
const SizedBox(width: 2),
Text(
'تم حله',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.success),
),
 ],
const Spacer(),
if (alert.repeatCount > 1)
Text(
'×${alert.repeatCount}',
style: theme.textTheme.bodySmall
    ?.copyWith(color: AppColors.muted),
),
],
),
],
),
),
);
}
}

class _SeverityPill extends StatelessWidget {
final AlertSeverity severity;
const _SeverityPill({required this.severity});

@override
Widget build(BuildContext context) {
final colors = alertColorsFor(severity);
return Container(
padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
decoration: BoxDecoration(
color: colors.bg,
borderRadius: BorderRadius.circular(10),
),
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
Icon(colors.icon, size: 12, color: colors.fg),
const SizedBox(width: 4),
Text(
severityLabelAr(severity),
style: TextStyle(
fontSize: 11,
fontWeight: FontWeight.w600,
color: colors.fg,
),
),
],
),
);
}
}

class AlertColorSet {
final Color fg;
final Color bg;
final IconData icon;
const AlertColorSet({
required this.fg,
required this.bg,
required this.icon,
});
}

AlertColorSet alertColorsFor(AlertSeverity severity) {
switch (severity) {
case AlertSeverity.critical:
return const AlertColorSet(
fg: AppColors.critical,
bg: AppColors.softRed,
icon: Icons.error_rounded,
);
case AlertSeverity.warning:
return const AlertColorSet(
fg: AppColors.warning,
bg: AppColors.softYellow,
icon: Icons.warning_rounded,
);
case AlertSeverity.info:
return const AlertColorSet(
fg: AppColors.water,
bg: AppColors.softBlue,
icon: Icons.info_rounded,
);
}
}

String severityLabelAr(AlertSeverity severity) => switch (severity) {
AlertSeverity.critical => 'حرج',
AlertSeverity.warning => 'تحذير',
AlertSeverity.info => 'معلوماتي',
};

String relativeTimeAr(DateTime dt) {
final diff = DateTime.now().difference(dt);
if (diff.inSeconds < 60) return 'قبل ${diff.inSeconds} ثانية';
if (diff.inMinutes < 60) return 'قبل ${diff.inMinutes} دقيقة';
if (diff.inHours < 24) return 'قبل ${diff.inHours} ساعة';
return 'قبل ${diff.inDays} يوم';
}