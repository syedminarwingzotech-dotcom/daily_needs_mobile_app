import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/app.dart';
import 'package:daily_needs_mobile_app/flavors.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';

void initFlavorConfig() {
  const flavorName = String.fromEnvironment(
    'FLAVOR',
    defaultValue: '',
  );

  if (flavorName.isNotEmpty) {
    F.appFlavor = Flavor.values.firstWhere(
      (element) => element.name == flavorName,
      orElse: () => Flavor.dev,
    );
  } else {
    F.appFlavor = Flavor.prod;
  }

  final defaultApiUrl = F.appFlavor == Flavor.dev
      ? FlavorValues.devApiUrl
      : FlavorValues.prodApiUrl;

  final apiUrl = const String.fromEnvironment('API_URL').isNotEmpty
      ? const String.fromEnvironment('API_URL')
      : defaultApiUrl;

  final appName = const String.fromEnvironment('APP_NAME').isNotEmpty
      ? const String.fromEnvironment('APP_NAME')
      : F.title;

  final enableLogging = const bool.fromEnvironment(
    'ENABLE_LOGGING',
    defaultValue: false,
  );

  if (kReleaseMode && !enableLogging) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  FlavorConfig(
    flavor: flavorName.isNotEmpty ? F.appFlavor : null,
    appName: appName,
    apiBaseUrl: apiUrl,
    enableLogging: enableLogging,
  );
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initFlavorConfig();
  runApp(const App());
}
