import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:daily_needs_mobile_app/flavors.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/local_prefs_service.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/providers/data_providers/startup_provider.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

void main() {
  setUp(() {
    F.appFlavor = Flavor.dev;
    FlavorConfig(
      flavor: Flavor.dev,
      appName: 'Daily Needs Dev',
      apiBaseUrl: 'http://192.168.1.8:3001/api',
      enableLogging: false,
    );
    SharedPreferences.setMockInitialValues({});
  });

  test('StartupRepository returns Success<List<CountryCurrencyOption>> on 200', () async {
    final mockClient = MockClient((request) async {
      if (request.url.path.endsWith('/shipping/country-options')) {
        return http.Response(
          jsonEncode({
            'status': 'SUCCESS',
            'message': 'OK',
            'data': [
              {
                'countryId': 1,
                'countryName': 'United States',
                'countryCode': 'US',
                'currencyId': 1,
                'currencyCode': 'USD',
                'currencySymbol': '\$',
                'exchangeRate': 1.0,
              },
            ],
          }),
          200,
        );
      }
      return http.Response('Not found', 404);
    });

    final prefs = await SharedPreferences.getInstance();
    final httpClient = HttpClient(
      client: mockClient,
      tokenStorage: InMemoryTokenStorage(),
      enableLogging: false,
    );
    final repo = StartupRepository(
      startupProvider: StartupProvider(httpClient: httpClient),
      tokenStorage: InMemoryTokenStorage(),
      localPrefs: LocalPrefsService(prefs),
    );

    final result = await repo.fetchCountryOptions();
    expect(result, isA<Success<List<CountryCurrencyOption>>>());
    final options = (result as Success<List<CountryCurrencyOption>>).data;
    expect(options, hasLength(1));
    expect(options.first.countryCode, 'US');
    httpClient.dispose();
  });

  test('StartupRepository returns Failure<bool> when /health returns 503', () async {
    final mockClient = MockClient(
      (_) async => http.Response(jsonEncode({'message': 'Down'}), 503),
    );

    final prefs = await SharedPreferences.getInstance();
    final httpClient = HttpClient(
      client: mockClient,
      tokenStorage: InMemoryTokenStorage(),
      enableLogging: false,
    );
    final repo = StartupRepository(
      startupProvider: StartupProvider(httpClient: httpClient),
      tokenStorage: InMemoryTokenStorage(),
      localPrefs: LocalPrefsService(prefs),
    );

    final result = await repo.checkHealth();
    expect(result, isA<Failure<bool>>());
    expect((result as Failure<bool>).error.statusCode, 503);
    httpClient.dispose();
  });
}
