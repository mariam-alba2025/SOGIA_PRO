 // lib/features/alerts/presentation/pages/alerts_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/colors.dart';
import '../../data/alerts_providers.dart';
import '../../domain/alert.dart';
import '../widgets/alert_card.dart';
import '../widgets/alert_detail_sheet.dart';

class AlertsPage extends ConsumerStatefulWidget {
const AlertsPage({super.key});

@override
ConsumerState<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends ConsumerState<AlertsPage> {
AlertSeverity? _filter;

@override
Widget build(BuildContext context) {
final alertsAsync = ref.watch(alertsListProvider);

return Scaffold(
appBar: AppBar(title: const Text('التنبيهات')),
body: SafeArea(
child: Column(
children: [
Padding(
padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
child: SingleChildScrollView(
scrollDirection: Axis.horizontal,
child: Row(
children: [
_FilterChip(
label: 'الكل',
selected: _filter == null,
onTap: () => setState(() => _filter = null),
),
const SizedBox(width: 8),
_FilterChip(
label: 'حرج',
selected: _filter == AlertSeverity.critical,
onTap: () =>
setState(() => _filter = AlertSeverity.critical),
),
const SizedBox(width: 8),
_FilterChip(
label: 'تحذير',
selected: _filter == AlertSeverity.warning,
onTap: () =>
setState(() => _filter = AlertSeverity.warning),
),
const SizedBox(width: 8),
_FilterChip(
label: 'معلوماتي',
selected: _filter == AlertSeverity.info,
onTap: () =>
setState(() => _filter = AlertSeverity.info),
),
],
),
),
),
Expanded(
child: alertsAsync.when(
loading: () => const Center(child: CircularProgressIndicator()),
error: (e, _) => Center(child: Text('خطأ: $e')),
data: (all) {
final alerts = _filter == null
? all
    : all.where((a) => a.severity == _filter).toList();
if (alerts.isEmpty) return const _EmptyState();
return ListView.separated(
padding: const EdgeInsets.all(16),
itemCount: alerts.length,
separatorBuilder: (_, __) => const SizedBox(height: 12),
itemBuilder: (_, i) => AlertCard(
alert: alerts[i],
onTap: () => showAlertDetailSheet(context, alerts[i]),
),
);
},
),
),
],
),
),
);
}
}

class _FilterChip extends StatelessWidget {
final String label;
final bool selected;
final VoidCallback onTap;
const _FilterChip({
required this.label,
required this.selected,
required this.onTap,
});

@override
Widget build(BuildContext context) {
return ChoiceChip(
label: Text(label),
selected: selected,
onSelected: (_) => onTap(),
labelStyle: TextStyle(
color: selected ? Colors.white : AppColors.onSurface,
fontWeight: FontWeight.w600,
),
selectedColor: AppColors.primary,
backgroundColor: AppColors.surface,
side: BorderSide(
color: selected ? AppColors.primary : AppColors.outline,
),
showCheckmark: false,
);
}
}
 class _EmptyState extends StatelessWidget {
const _EmptyState();

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Icon(Icons.notifications_none,
size: 64, color: AppColors.muted),
const SizedBox(height: 12),
Text(
'لا توجد تنبيهات في هذه الفئة',
style: theme.textTheme.bodyMedium?.copyWith(
color: AppColors.muted,
),
),
],
),
);
}
}