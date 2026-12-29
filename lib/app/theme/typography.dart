// lib/app/theme/typography.dart
import 'package:flutter/material.dart';

/// أنماط نصوص Material 3 مُهيّأة للعربية.
///
/// ارتفاعات السطر (height) مضبوطة للحروف العربية: قيم 1.5–1.6 للنصوص
/// الأساسية لأن الحروف العربية تحمل نقاطاً علوية وسفلية تحتاج فسحة.
/// الخط: نعتمد على fallback النظام (Noto Sans Arabic على Android).
class AppTypography {
  AppTypography._();

  static const TextTheme textTheme = TextTheme(
    // ── عروض (Display) — عناوين ضخمة، شاشات فارغة ───────────
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      height: 1.3,
    ),

    // ── عناوين (Headline) — أقسام رئيسية ─────────────────────
    headlineLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 1.35,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.35,
    ),
    headlineSmall: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.35,
    ),

    // ── عناوين فرعية (Title) — بطاقات، AppBar ────────────────
    titleLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    titleMedium: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.4,
    ),

    // ── نصوص (Body) — محتوى أساسي ────────────────────────────
    bodyLarge: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.55,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.55,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.5,
    ),

    // ── تسميات (Label) — أزرار، شرائح ────────────────────────
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.35,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.35,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      height: 1.3,
    ),
  );
}