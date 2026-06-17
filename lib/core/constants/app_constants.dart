import 'package:flutter/material.dart';
import 'package:notsmith/core/constants/app_colors.dart';

/// Forge Industrial Design System — Constantes de espaciado y bordes
abstract class AppSpacing {
  static const double unit = 4.0;
  static const double screenPadding = 16.0;
  static const double cardGap = 12.0;
  static const double sectionGap = 24.0;
  static const double componentPaddingX = 16.0;
  static const double componentPaddingY = 12.0;
}

/// Bordes estándar del design system
abstract class AppBorders {
  static const BorderRadius sm = BorderRadius.all(Radius.circular(4));
  static const BorderRadius md = BorderRadius.all(Radius.circular(8));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(12));
  static const BorderRadius xl = BorderRadius.all(Radius.circular(16));
  static const BorderRadius full = BorderRadius.all(Radius.circular(9999));

  static const Border standard = Border.fromBorderSide(
    BorderSide(color: AppColors.forgeInteraction, width: 1),
  );
}

/// Duraciones de animación
abstract class AppDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration pageTransition = Duration(milliseconds: 400);
}

/// Curves de animación
abstract class AppCurves {
  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve easeIn = Curves.easeInCubic;
  static const Curve spring = Curves.elasticOut;
  static const Curve bounce = Curves.bounceOut;
}
