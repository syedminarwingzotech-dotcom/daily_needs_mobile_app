import 'package:daily_needs_mobile_app/flavors.dart';

/// The `--dart-define=FLAVOR` value this app was built with (empty for
/// production, matching `main()`).
const String buildFlavorName = String.fromEnvironment('FLAVOR');

/// Whether this is a production build: `FLAVOR=prod` or no `FLAVOR` at all.
const bool isProductionBuild =
    buildFlavorName == '' || buildFlavorName == 'prod';

/// Holds all runtime flavor configuration values for the Daily Needs app.
class FlavorConfig {
  final Flavor? flavor;
  final String appName;
  final String apiBaseUrl;
  final bool enableLogging;

  static FlavorConfig? _instance;

  factory FlavorConfig({
    Flavor? flavor,
    required String appName,
    required String apiBaseUrl,
    required bool enableLogging,
  }) {
    _instance = FlavorConfig._internal(
      flavor: flavor,
      appName: appName,
      apiBaseUrl: apiBaseUrl,
      enableLogging: enableLogging,
    );
    return _instance!;
  }

  FlavorConfig._internal({
    this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableLogging,
  });

  static FlavorConfig get instance {
    if (_instance == null) {
      throw StateError(
        'FlavorConfig has not been initialized. '
        'Call FlavorConfig() constructor first.',
      );
    }
    return _instance!;
  }

  static bool isProduction() =>
      _instance?.flavor == null || _instance?.flavor == Flavor.prod;

  static bool isDev() => _instance?.flavor == Flavor.dev;

  @override
  String toString() {
    return 'FlavorConfig{flavor: $flavor, appName: $appName, apiBaseUrl: $apiBaseUrl, enableLogging: $enableLogging}';
  }
}

/// Compile-time default values read from `--dart-define`.
class FlavorValues {
  static const String devApiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:3001/api',
  );

  static const String prodApiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://api.dailyneeds.example.com/api',
  );
}
