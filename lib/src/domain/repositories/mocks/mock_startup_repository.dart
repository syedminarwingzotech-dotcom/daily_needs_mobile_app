import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/general_settings.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

/// Mock implementation of [IStartupRepository] for `--dart-define=USE_MOCKS=true`
/// and offline UI testing.
class MockStartupRepository implements IStartupRepository {
  MockStartupRepository({
    this.healthy = true,
    this.session = const RestoredSession(),
    this.welcomeSeen = false,
  });

  final bool healthy;
  final RestoredSession session;
  bool welcomeSeen;
  CountryCurrencyOption? savedCountry;

  @override
  Future<Result<bool>> checkHealth() async => Success(healthy);

  @override
  Future<Result<GeneralSettings>> fetchGeneralSettings() async => Success(
        const GeneralSettings(
          currencyCode: 'USD',
          currencySymbol: '\$',
        ),
      );

  @override
  Future<Result<List<CountryCurrencyOption>>> fetchCountryOptions() async =>
      Success(const [
        CountryCurrencyOption(
          countryId: 1,
          countryName: 'United States',
          countryCode: 'US',
          currencyCode: 'USD',
          currencySymbol: '\$',
          exchangeRate: 1.0,
        ),
        CountryCurrencyOption(
          countryId: 2,
          countryName: 'United Kingdom',
          countryCode: 'GB',
          currencyCode: 'GBP',
          currencySymbol: '£',
          exchangeRate: 0.79,
        ),
      ]);

  @override
  Future<RestoredSession> restoreSession() async => session;

  @override
  CountryCurrencyOption? getSavedCountry() => savedCountry;

  @override
  Future<void> saveSelectedCountry(CountryCurrencyOption option) async {
    savedCountry = option;
  }

  @override
  bool getWelcomeSeen() => welcomeSeen;

  @override
  Future<void> setWelcomeSeen(bool seen) async {
    welcomeSeen = seen;
  }
}
