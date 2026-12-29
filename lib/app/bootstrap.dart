// lib/app/bootstrap.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/network/live/live_providers.dart';
import 'app.dart';

/// نقطة تهيئة التطبيق.
///
/// يُنشئ ProviderContainer موحّد، يبدأ LiveBridge (اتصال WebSocket)،
/// ثم يُشغّل التطبيق داخل UncontrolledProviderScope يستخدم نفس الحاوية.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final container = ProviderContainer();

  // ابدأ الجسر — يفتح البث الحي ويضبط ConnectionManager.
  container.read(liveBridgeProvider).start();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const SuqyaApp(),
    ),
  );
}