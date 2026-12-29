// lib/app/theme/colors.dart
import 'package:flutter/material.dart';

/// لوحة ألوان مستخلصة من النموذج الأولي (بروتوتايب مشروع سُقيا).
class AppColors {
  AppColors._();

  // ── رئيسي ───────────────────────────────────────────────
  static const Color primary = Color(0xFF1F6E5C);
  static const Color primaryDark = Color(0xFF154A3E);
  static const Color water = Color(0xFF4A9DD4);

  // ── دلالية ─────────────────────────────────────────────
  static const Color success = Color(0xFF2E9B67);
  static const Color warning = Color(0xFFF0AD4E);
  static const Color critical = Color(0xFFDC3545);

  // ── محايدات ─────────────────────────────────────────────
  static const Color background = Color(0xFFF5F7F6);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF1B3A2E);
  static const Color muted = Color(0xFF6B7C74);
  static const Color outline = Color(0xFFE0E6E3);

  // ── خلفيات ناعمة للبطاقات ────────────────────────────────
  static const Color softGreen = Color(0xFFEAF6F0);
  static const Color softBlue = Color(0xFFE7F2FB);
  static const Color softYellow = Color(0xFFFEF9E7);
  static const Color softRed = Color(0xFFFFF0EE);
}