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
  final String siteBaseUrl;
  final bool enableLogging;

  static FlavorConfig? _instance;

  factory FlavorConfig({
    Flavor? flavor,
    required String appName,
    required String apiBaseUrl,
    String siteBaseUrl = '',
    required bool enableLogging,
  }) {
    _instance = FlavorConfig._internal(
      flavor: flavor,
      appName: appName,
      apiBaseUrl: apiBaseUrl,
      siteBaseUrl: siteBaseUrl,
      enableLogging: enableLogging,
    );
    return _instance!;
  }

  FlavorConfig._internal({
    this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.siteBaseUrl,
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

  /// Base host for resolving relative `/uploads`, `/cdn`, and `/images` paths.
  String get mediaBaseUrl {
    final trimmed = apiBaseUrl.replaceAll(RegExp(r'/+$'), '');
    if (trimmed.endsWith('/api')) {
      return trimmed.substring(0, trimmed.length - 4);
    }
    return trimmed;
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
    defaultValue: 'http://192.168.1.8:3001/api',
  );

  static const String prodApiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://dailyneedsworld.com/api',
  );

  static const String devSiteBaseUrl = String.fromEnvironment(
    'SITE_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );

  static const String prodSiteBaseUrl = String.fromEnvironment(
    'SITE_BASE_URL',
    defaultValue: 'https://dailyneedsworld.com',
  );
}
