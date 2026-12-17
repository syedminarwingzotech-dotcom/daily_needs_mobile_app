import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';

/// Daily Needs Material 3 theme matching `sca-mobile-app/lib/src/core/utils/app_theme.dart`.
class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => buildLightTheme();

  static ThemeData buildLightTheme({TextTheme? textThemeOverride}) {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: DnColors.primary,
      primary: DnColors.primary,
      surface: DnColors.white,
      error: DnColors.error,
      brightness: Brightness.light,
    );

    final baseTextTheme = ThemeData.light().textTheme;
    final poppins =
        textThemeOverride ?? GoogleFonts.poppinsTextTheme(baseTextTheme);

    return ThemeData(
      useMaterial3: true,
      colorScheme: baseScheme,
      scaffoldBackgroundColor: DnColors.background,
      textTheme: poppins.apply(
        bodyColor: DnColors.textPrimary,
        displayColor: DnColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: DnColors.white,
        foregroundColor: DnColors.textPrimary,
        elevation: AppConstants.defaultElevation,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: poppins.titleLarge?.copyWith(
          color: DnColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      cardTheme: CardThemeData(
        color: DnColors.white,
        elevation: AppConstants.defaultElevation,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          side: const BorderSide(color: DnColors.borderSubtle),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DnColors.primary,
          foregroundColor: DnColors.white,
          minimumSize: const Size.fromHeight(AppConstants.primaryButtonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          ),
          textStyle: poppins.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          elevation: AppConstants.defaultElevation,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DnColors.primary,
          minimumSize: const Size.fromHeight(AppConstants.primaryButtonHeight),
          side: const BorderSide(color: DnColors.primary, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          ),
          textStyle: poppins.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: DnColors.primary,
          minimumSize: const Size(
            AppConstants.minTapTarget,
            AppConstants.minTapTarget,
          ),
          textStyle: poppins.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DnColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          borderSide: const BorderSide(color: DnColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          borderSide: const BorderSide(color: DnColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          borderSide: const BorderSide(color: DnColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          borderSide: const BorderSide(color: DnColors.error),
        ),
        hintStyle: poppins.bodyMedium?.copyWith(color: DnColors.textMuted),
      ),
      dividerTheme: const DividerThemeData(
        color: DnColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
