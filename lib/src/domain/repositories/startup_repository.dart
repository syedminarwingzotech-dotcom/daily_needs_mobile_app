import 'dart:convert';

import 'package:daily_needs_mobile_app/src/core/services/local_prefs_service.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/general_settings.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/user_profile.dart';
import 'package:daily_needs_mobile_app/src/domain/providers/data_providers/startup_provider.dart';

class RestoredSession {
  const RestoredSession({
    this.accessToken,
    this.user,
  });

  final String? accessToken;
  final UserProfile? user;

  bool get isAuthenticated => accessToken != null && accessToken!.isNotEmpty;
}

/// Contract for startup configuration, country/currency options, and session
/// restoration (matching `sca-mobile-app` `I*Repository` + `Result<T>` pattern).
abstract class IStartupRepository {
  Future<Result<bool>> checkHealth();
  Future<Result<GeneralSettings>> fetchGeneralSettings();
  Future<Result<List<CountryCurrencyOption>>> fetchCountryOptions();
  Future<RestoredSession> restoreSession();
  CountryCurrencyOption? getSavedCountry();
  Future<void> saveSelectedCountry(CountryCurrencyOption option);
  bool getWelcomeSeen();
  Future<void> setWelcomeSeen(bool seen);
}

class StartupRepository implements IStartupRepository {
  StartupRepository({
    required StartupProvider startupProvider,
    required ITokenStorage tokenStorage,
    required LocalPrefsService localPrefs,
  })  : _startupProvider = startupProvider,
        _tokenStorage = tokenStorage,
        _localPrefs = localPrefs;

  final StartupProvider _startupProvider;
  final ITokenStorage _tokenStorage;
  final LocalPrefsService _localPrefs;

  @override
  Future<Result<bool>> checkHealth() async {
    try {
      final apiResponse = await _startupProvider.checkHealth();
      return Success(apiResponse.isSuccess || apiResponse.data != null);
    } on APIError catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(APIError.fromException(e));
    }
  }

  @override
  Future<Result<GeneralSettings>> fetchGeneralSettings() async {
    try {
      final apiResponse = await _startupProvider.getGeneralSettings();
      if (apiResponse.data is Map<String, dynamic>) {
        final settings = GeneralSettings.fromJson(
          apiResponse.data as Map<String, dynamic>,
        );
        await _localPrefs.setGeneralSettingsJson(jsonEncode(settings.toJson()));
        return Success(settings);
      }
      return Failure(APIError.fromHttpResponse(500, 'Invalid settings payload'));
    } on APIError catch (e) {
      final cached = _readCachedGeneralSettings();
      if (cached != null) return Success(cached);
      return Failure(e);
    } on Exception catch (e) {
      final cached = _readCachedGeneralSettings();
      if (cached != null) return Success(cached);
      return Failure(APIError.fromException(e));
    }
  }

  GeneralSettings? _readCachedGeneralSettings() {
    final cached = _localPrefs.getGeneralSettingsJson();
    if (cached == null || cached.isEmpty) return null;
    try {
      return GeneralSettings.fromJson(
        jsonDecode(cached) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Result<List<CountryCurrencyOption>>> fetchCountryOptions() async {
    try {
      final apiResponse = await _startupProvider.getCountryOptions();
      final rawList = apiResponse.data;
      if (rawList is List) {
        final options = rawList
            .whereType<Map<String, dynamic>>()
            .map(CountryCurrencyOption.fromJson)
            .toList();
        return Success(options);
      }
      return Success(const []);
    } on APIError catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(APIError.fromException(e));
    }
  }

  @override
  Future<RestoredSession> restoreSession() async {
    final token = await _tokenStorage.getAccessToken();
    if (token == null || token.isEmpty) {
      return const RestoredSession();
    }

    UserProfile? user;
    final userJson = await _tokenStorage.getUserJson();
    if (userJson != null && userJson.isNotEmpty) {
      try {
        user = UserProfile.fromJson(
          jsonDecode(userJson) as Map<String, dynamic>,
        );
      } catch (_) {
        user = null;
      }
    }

    return RestoredSession(accessToken: token, user: user);
  }

  @override
  CountryCurrencyOption? getSavedCountry() {
    final raw = _localPrefs.getSelectedCountryJson();
    if (raw == null || raw.isEmpty) return null;
    try {
      return CountryCurrencyOption.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveSelectedCountry(CountryCurrencyOption option) {
    return _localPrefs.setSelectedCountryJson(jsonEncode(option.toJson()));
  }

  @override
  bool getWelcomeSeen() => _localPrefs.getWelcomeSeen();

  @override
  Future<void> setWelcomeSeen(bool seen) => _localPrefs.setWelcomeSeen(seen);
}
