// lib/app/router/splash_page.dart
import 'package:flutter/material.dart';

import '../localization/strings_ar.dart';

/// شاشة إقلاع مؤقتة. تُستبدل بشاشة Splash حقيقية في المرحلة 3.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(StringsAr.appName, style: textTheme.displayLarge),
            const SizedBox(height: 8),
            Text(StringsAr.appTagline, style: textTheme.bodyMedium),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}