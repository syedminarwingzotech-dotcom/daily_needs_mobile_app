import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstraction for secure authentication token & session storage.
abstract class ITokenStorage {
  Future<String?> getAccessToken();
  Future<void> setAccessToken(String token);
  Future<String?> getRefreshToken();
  Future<void> setRefreshToken(String token);
  Future<String?> getUserJson();
  Future<void> setUserJson(String json);
  Future<void> clearTokens();
}

/// Secure keystore/keychain-backed implementation using [FlutterSecureStorage].
class SecureTokenStorage implements ITokenStorage {
  SecureTokenStorage([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const String _accessTokenKey = 'dn_access_token';
  static const String _refreshTokenKey = 'dn_refresh_token';
  static const String _userJsonKey = 'dn_user_details';

  @override
  Future<String?> getAccessToken() => _storage.read(key: _accessTokenKey);

  @override
  Future<void> setAccessToken(String token) =>
      _storage.write(key: _accessTokenKey, value: token);

  @override
  Future<String?> getRefreshToken() => _storage.read(key: _refreshTokenKey);

  @override
  Future<void> setRefreshToken(String token) =>
      _storage.write(key: _refreshTokenKey, value: token);

  @override
  Future<String?> getUserJson() => _storage.read(key: _userJsonKey);

  @override
  Future<void> setUserJson(String json) =>
      _storage.write(key: _userJsonKey, value: json);

  @override
  Future<void> clearTokens() async {
    await Future.wait([
      _storage.delete(key: _accessTokenKey),
      _storage.delete(key: _refreshTokenKey),
      _storage.delete(key: _userJsonKey),
    ]);
  }
}

/// In-memory token storage for unit and widget tests.
class InMemoryTokenStorage implements ITokenStorage {
  String? _accessToken;
  String? _refreshToken;
  String? _userJson;

  @override
  Future<String?> getAccessToken() async => _accessToken;

  @override
  Future<void> setAccessToken(String token) async => _accessToken = token;

  @override
  Future<String?> getRefreshToken() async => _refreshToken;

  @override
  Future<void> setRefreshToken(String token) async => _refreshToken = token;

  @override
  Future<String?> getUserJson() async => _userJson;

  @override
  Future<void> setUserJson(String json) async => _userJson = json;

  @override
  Future<void> clearTokens() async {
    _accessToken = null;
    _refreshToken = null;
    _userJson = null;
  }
}
