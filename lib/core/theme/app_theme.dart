import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Forge Industrial Design System — Tema oscuro
abstract class AppTheme {
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.forgeBase,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.forgePrimary,
          onPrimary: Color(0xFF5C1A00),
          primaryContainer: AppColors.forgeOrange,
          onPrimaryContainer: Color(0xFF581900),
          secondary: AppColors.secondary,
          onSecondary: Color(0xFF00391B),
          secondaryContainer: AppColors.secondaryContainer,
          onSecondaryContainer: Color(0xFF004A25),
          tertiary: AppColors.tertiary,
          onTertiary: Color(0xFF68000C),
          tertiaryContainer: AppColors.tertiaryContainer,
          onTertiaryContainer: Color(0xFF65000B),
          error: AppColors.forgeError,
          onError: Color(0xFF690005),
          errorContainer: Color(0xFF93000A),
          onErrorContainer: Color(0xFFFFDAD6),
          surface: AppColors.forgeSurface,
          onSurface: AppColors.forgeText,
          surfaceContainerHighest: AppColors.surfaceContainerHighest,
          outline: AppColors.forgeOutline,
          outlineVariant: AppColors.forgeOutlineVariant,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.forgeSurface,
          foregroundColor: AppColors.forgeText,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        cardTheme: CardThemeData(
          color: AppColors.forgeSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(
              color: AppColors.forgeInteraction,
              width: 1,
            ),
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: AppColors.forgeInteraction,
          thickness: 1,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.forgeOrange,
          linearTrackColor: AppColors.forgeInteraction,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.forgeInteraction,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.forgeInteraction),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.forgeInteraction),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.forgeOrange),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.forgeOrange,
            foregroundColor: AppColors.forgeBase,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
            foregroundColor: AppColors.forgeMuted,
          ),
        ),
        pageTransitionsTheme: PageTransitionsTheme(
          builders: {
            TargetPlatform.android: ZoomPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceContainerHigh,
          contentTextStyle: const TextStyle(color: AppColors.forgeText),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
}
