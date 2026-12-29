// lib/features/reports/presentation/reports_routes.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import 'pages/reports_page.dart';

final reportsRoutesProvider = Provider<List<RouteBase>>((ref) => [
  GoRoute(
    path: Routes.reports,
    builder: (_, __) => const ReportsPage(),
  ),
]);