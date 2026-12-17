/// Application constants used throughout Daily Needs (matching `AppConstants`).
class AppConstants {
  AppConstants._();

  // App Settings
  static const String appName = 'Daily Needs';
  static const String appVersion = '1.0.0';

  // Layout & Wireframe Spacing (390 logical px reference width)
  static const double defaultPadding = 16.0;
  static const double sectionGap = 20.0;
  static const double itemGap = 12.0;
  static const double smallGap = 8.0;

  static const double defaultRadius = 10.0;
  static const double cardRadius = 12.0;
  static const double bannerRadius = 16.0;
  static const double pillRadius = 999.0;
  static const double defaultElevation = 0.0;

  // Accessible Tap Targets (48-52 px)
  static const double minTapTarget = 48.0;
  static const double primaryButtonHeight = 50.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
