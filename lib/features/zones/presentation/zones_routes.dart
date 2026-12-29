// lib/features/zones/presentation/zones_routes.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import 'pages/zone_detail_page.dart';

final zonesRoutesProvider = Provider<List<RouteBase>>((ref) => [
  GoRoute(
    path: Routes.zoneDetailPattern,
    builder: (context, state) {
      final zoneId = state.pathParameters['zoneId']!;
      return ZoneDetailPage(zoneId: zoneId);
    },
  ),
]);