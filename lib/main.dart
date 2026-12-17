import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show appFlavor;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:daily_needs_mobile_app/app.dart';
import 'package:daily_needs_mobile_app/flavors.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/local_prefs_service.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';
import 'package:daily_needs_mobile_app/src/domain/providers/data_providers/home_provider.dart';
import 'package:daily_needs_mobile_app/src/domain/providers/data_providers/startup_provider.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/home_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/mocks/mock_home_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/mocks/mock_startup_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

void initFlavorConfig() {
  const defineFlavor = String.fromEnvironment(
    'FLAVOR',
    defaultValue: '',
  );
  final resolvedFlavor =
      defineFlavor.isNotEmpty ? defineFlavor : (appFlavor ?? '');

  if (resolvedFlavor.isNotEmpty) {
    F.appFlavor = Flavor.values.firstWhere(
      (element) => element.name == resolvedFlavor,
      orElse: () => Flavor.dev,
    );
  } else {
    F.appFlavor = kDebugMode ? Flavor.dev : Flavor.prod;
  }

  final defaultApiUrl = F.appFlavor == Flavor.dev
      ? FlavorValues.devApiUrl
      : FlavorValues.prodApiUrl;

  final defaultSiteBaseUrl = F.appFlavor == Flavor.dev
      ? FlavorValues.devSiteBaseUrl
      : FlavorValues.prodSiteBaseUrl;

  final apiUrl = const String.fromEnvironment('API_URL').isNotEmpty
      ? const String.fromEnvironment('API_URL')
      : defaultApiUrl;

  final siteBaseUrl = const String.fromEnvironment('SITE_BASE_URL').isNotEmpty
      ? const String.fromEnvironment('SITE_BASE_URL')
      : defaultSiteBaseUrl;

  final appName = const String.fromEnvironment('APP_NAME').isNotEmpty
      ? const String.fromEnvironment('APP_NAME')
      : F.title;

  const hasLoggingDefine = bool.hasEnvironment('ENABLE_LOGGING');
  final enableLogging = hasLoggingDefine
      ? const bool.fromEnvironment('ENABLE_LOGGING')
      : F.appFlavor == Flavor.dev;

  if (kReleaseMode && !enableLogging) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  FlavorConfig(
    flavor: F.appFlavor,
    appName: appName,
    apiBaseUrl: apiUrl,
    siteBaseUrl: siteBaseUrl,
    enableLogging: enableLogging,
  );

  if (enableLogging) {
    debugPrint(
      '[Config] flavor=${F.name}, apiBaseUrl=$apiUrl, siteBaseUrl=$siteBaseUrl, enableLogging=$enableLogging',
    );
  }
}

/// Builds the root DI container ([MultiProvider]) wrapping [App]
/// (matching `sca-mobile-app/lib/main.dart`).
Future<Widget> getMainApp() async {
  initFlavorConfig();

  const useMocks = bool.fromEnvironment('USE_MOCKS', defaultValue: false);

  final prefs = await SharedPreferences.getInstance();
  final localPrefs = LocalPrefsService(prefs);
  final tokenStorage = SecureTokenStorage();
  final httpClient = HttpClient(tokenStorage: tokenStorage);

  return MultiProvider(
    providers: [
      Provider<ITokenStorage>.value(value: tokenStorage),
      Provider<LocalPrefsService>.value(value: localPrefs),
      Provider<HttpClient>.value(value: httpClient),
      Provider<StartupProvider>(
        create: (_) => StartupProvider(httpClient: httpClient),
      ),
      Provider<IStartupRepository>(
        create: (context) => useMocks
            ? MockStartupRepository()
            : StartupRepository(
                startupProvider: context.read<StartupProvider>(),
                tokenStorage: tokenStorage,
                localPrefs: localPrefs,
              ),
      ),
      Provider<HomeProvider>(
        create: (_) => HomeProvider(httpClient: httpClient),
      ),
      Provider<IHomeRepository>(
        create: (context) => useMocks
            ? MockHomeRepository()
            : HomeRepository(
                homeProvider: context.read<HomeProvider>(),
              ),
      ),
    ],
    child: const App(),
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(await getMainApp());
}
