import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Forge Industrial Design System — Tipografía
abstract class AppTypography {
  static const String _geist = 'Geist';
  static const String _inter = 'Inter';
  static const String _jetbrains = 'JetBrainsMono';

  // Display — 32px, 700 (Geist)
  static const TextStyle display = TextStyle(
    fontFamily: _geist,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.02,
    color: AppColors.forgeText,
  );

  // Headline Large — 24px, 700 (Geist)
  static const TextStyle headlineLg = TextStyle(
    fontFamily: _geist,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.02,
    color: AppColors.forgeText,
  );

  // Headline Medium — 20px, 600 (Geist)
  static const TextStyle headlineMd = TextStyle(
    fontFamily: _geist,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.01,
    color: AppColors.forgeText,
  );

  // Body Large — 16px, 400 (Inter)
  static const TextStyle bodyLg = TextStyle(
    fontFamily: _inter,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.forgeText,
  );

  // Body Medium — 14px, 400 (Inter)
  static const TextStyle bodyMd = TextStyle(
    fontFamily: _inter,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
    color: AppColors.forgeMuted,
  );

  // Label Small — 12px, 600 (Geist)
  static const TextStyle labelSm = TextStyle(
    fontFamily: _geist,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.08,
    color: AppColors.forgeMuted,
  );

  // Code Block — 14px, 400 (JetBrains Mono)
  static const TextStyle codeBlock = TextStyle(
    fontFamily: _jetbrains,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.57,
    color: AppColors.forgeOrange,
  );
}
