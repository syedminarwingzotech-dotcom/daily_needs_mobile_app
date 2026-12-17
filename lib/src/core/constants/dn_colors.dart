import 'dart:ui';

/// Color constants for the Daily Needs mobile app (matching `CrcColors` structure).
class DnColors {
  DnColors._();

  // ==========================================================================
  // Brand & Green shades
  // ==========================================================================
  static const Color primary = Color(0xFF166534);
  static const Color primaryDark = Color(0xFF14532D);
  static const Color primarySoft = Color(0xFFE8F2EA);
  static const Color success = Color(0xFF15803D);

  // ==========================================================================
  // Background & Surface shades
  // ==========================================================================
  static const Color background = Color(0xFFF4F7F5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF3F4F6);

  // ==========================================================================
  // Text & Grey shades
  // ==========================================================================
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color grey1 = Color(0xFF9E9E9E);
  static const Color border = Color(0xFFD1D5DB);
  static const Color borderSubtle = Color(0xFFE5E7EB);

  // ==========================================================================
  // Black / Shadow shades
  // ==========================================================================
  static const Color shadowBlack12 = Color(0x1E000000);

  // ==========================================================================
  // Status shades (Red / Warning)
  // ==========================================================================
  static const Color error = Color(0xFFB91C1C);
  static const Color errorSoft = Color(0xFFFDEDED);
  static const Color warning = Color(0xFFB45309);
  static const Color warningSoft = Color(0xFFFEF3C7);
}
