import 'package:shared_preferences/shared_preferences.dart';

/// Persists non-sensitive preferences (selected country/currency, cached
/// general settings, recent searches, onboarding flag).
class LocalPrefsService {
  LocalPrefsService(this._prefs);

  final SharedPreferences _prefs;

  static const String _selectedCountryKey = 'dn_selected_country';
  static const String _generalSettingsKey = 'dn_general_settings';
  static const String _welcomeSeenKey = 'dn_welcome_seen';
  static const String _recentSearchesKey = 'dn_recent_searches';

  String? getSelectedCountryJson() => _prefs.getString(_selectedCountryKey);

  Future<void> setSelectedCountryJson(String json) =>
      _prefs.setString(_selectedCountryKey, json);

  String? getGeneralSettingsJson() => _prefs.getString(_generalSettingsKey);

  Future<void> setGeneralSettingsJson(String json) =>
      _prefs.setString(_generalSettingsKey, json);

  bool getWelcomeSeen() => _prefs.getBool(_welcomeSeenKey) ?? false;

  Future<void> setWelcomeSeen(bool seen) =>
      _prefs.setBool(_welcomeSeenKey, seen);

  List<String> getRecentSearches() =>
      _prefs.getStringList(_recentSearchesKey) ?? const [];

  Future<void> setRecentSearches(List<String> terms) =>
      _prefs.setStringList(_recentSearchesKey, terms);
}
