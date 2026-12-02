import 'package:flutter/material.dart';

/// Forge Industrial Design System — Paleta de colores
abstract class AppColors {
  // Base
  static const Color forgeBase = Color(0xFF0D0D0D);
  static const Color forgeSurface = Color(0xFF232323);
  static const Color forgeInteraction = Color(0xFF2E2E2E);

  // Primary (Forge Orange)
  static const Color forgeOrange = Color(0xFFE8754A);
  static const Color forgePrimary = Color(0xFFFFB59B);
  static const Color forgeOrangeContainer = Color(0xFFE8754A);

  // Logo / steel
  static const Color forgeSilver = Color(0xFFB1B1B1);

  // Text
  static const Color forgeText = Color(0xFFF5F5F5);
  static const Color forgeMuted = Color(0xFF9E9E9E);
  static const Color forgeEmpty = Color(0xFF616161);

  // Semantic
  static const Color forgeSuccess = Color(0xFFE8754A);
  static const Color forgeError = Color(0xFFFFB59B);

  // Outline
  static const Color forgeOutline = Color(0xFFA58B83);
  static const Color forgeOutlineVariant = Color(0xFF57423B);

  // Surfaces (Material 3 tonal)
  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color surfaceContainer = Color(0xFF201F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353534);
  static const Color surfaceBright = Color(0xFF3A3939);
  static const Color surfaceVariant = Color(0xFF353534);

  // Outline
  static const Color outline = Color(0xFFA58B83);
  static const Color outlineVariant = Color(0xFF57423B);

  // Secondary (neutral steel — keeps the palette monochromatic)
  static const Color secondary = Color(0xFFC8C6C8);
  static const Color secondaryContainer = Color(0xFF474649);

  // Tertiary (neutral steel)
  static const Color tertiary = Color(0xFFC6C6CF);
  static const Color tertiaryContainer = Color(0xFF95959E);
}
