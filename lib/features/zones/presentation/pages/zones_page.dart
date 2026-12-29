 // lib/features/zones/presentation/pages/zones_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../app/theme/colors.dart';
import '../../../../shared/demo/demo_farm_data.dart';
import '../../data/zones_providers.dart';

class ZonesPage extends ConsumerWidget {
const ZonesPage({super.key});

@override
Widget build(BuildContext context, WidgetRef ref) {
final zonesAsync = ref.watch(zonesSummaryProvider);

return Scaffold(
appBar: AppBar(title: const Text('المناطق')),
body: SafeArea(
child: zonesAsync.when(
loading: () => const Center(child: CircularProgressIndicator()),
error: (e, _) => Center(child: Text('خطأ: $e')),
data: (zones) => ListView(
padding: const EdgeInsets.all(16),
children: [
Text(
'اختر منطقة لمشاهدة تفاصيلها',
style: Theme.of(context).textTheme.bodyMedium?.copyWith(
color: AppColors.muted,
),
),
const SizedBox(height: 12),
GridView.count(
crossAxisCount: 2,
mainAxisSpacing: 12,
crossAxisSpacing: 12,
childAspectRatio: 1.05,
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
children: zones.map((z) => _ZoneGridCard(zone: z)).toList(),
),
],
),
),
),
);
}
}

class _ZoneGridCard extends StatelessWidget {
final DemoZoneSummary zone;
const _ZoneGridCard({required this.zone});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final statusColor =
zone.hasWarning ? AppColors.warning : AppColors.success;
return InkWell(
onTap: () => context.push(Routes.zoneDetail(zone.id)),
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
const Icon(Icons.eco, color: AppColors.primary, size: 20),
const SizedBox(width: 6),
Expanded(
child: Text(
zone.displayName,
style: theme.textTheme.titleSmall,
overflow: TextOverflow.ellipsis,
),
),
Container(
padding:
const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
decoration: BoxDecoration(
color: statusColor.withValues(alpha: 0.15),
borderRadius: BorderRadius.circular(10),
),
child: Text(
zone.statusLabel,
style: TextStyle(
fontSize: 11,
fontWeight: FontWeight.w600,
color: statusColor,
),
),
),
],
),
const Spacer(),
_MetricRow(
icon: Icons.water_drop_outlined,
iconColor: AppColors.water,
label: 'رطوبة التربة',
value: '${zone.moisture}%',
valueColor: AppColors.water,
),
const SizedBox(height: 8),
 _MetricRow(
icon: Icons.science_outlined,
iconColor: AppColors.primary,
label: 'EC',
value: '${zone.ec.toStringAsFixed(1)} dS/m',
valueColor: AppColors.onSurface,
),
],
),
),
);
}
}

class _MetricRow extends StatelessWidget {
final IconData icon;
final Color iconColor;
final String label;
final String value;
final Color valueColor;
const _MetricRow({
required this.icon,
required this.iconColor,
required this.label,
required this.value,
required this.valueColor,
});

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
return Row(
children: [
Icon(icon, size: 16, color: iconColor),
const SizedBox(width: 6),
Expanded(
child: Text(
label,
style: theme.textTheme.bodySmall?.copyWith(fontSize: 11),
overflow: TextOverflow.ellipsis,
),
),
Text(
value,
style: theme.textTheme.titleSmall?.copyWith(
color: valueColor,
fontWeight: FontWeight.bold,
fontSize: 14,
),
),
],
);
}
}