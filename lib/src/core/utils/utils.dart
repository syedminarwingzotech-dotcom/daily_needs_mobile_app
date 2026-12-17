import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:daily_needs_mobile_app/l10n/app_localizations.dart';
export 'package:daily_needs_mobile_app/l10n/app_localizations.dart';

/// Supported locales for Daily Needs.
const List<Locale> supportedLocales = [
  Locale('en'),
];

/// Localization delegates passed to [MaterialApp.router].
const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

/// Extensions on [BuildContext] matching `ScaBuildContext`.
extension DnBuildContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
  AppLocalizations? get maybeL10n => AppLocalizations.of(this);
  Locale get locale => Localizations.localeOf(this);
  String get languageCode => locale.languageCode;

  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
  Color get primaryColor => colorScheme.primary;
  Color get surfaceColor => colorScheme.surface;
  Color get errorColor => colorScheme.error;

  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;
  EdgeInsets get padding => MediaQuery.of(this).padding;
  EdgeInsets get viewPadding => MediaQuery.of(this).viewPadding;
}
