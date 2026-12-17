import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';

const Duration _defaultRequestTimeout = Duration(seconds: 30);

/// Simple HTTP client service using `package:http` (matching `sca-mobile-app`).
class HttpClient {
  HttpClient({
    http.Client? client,
    Map<String, String>? defaultHeaders,
    required ITokenStorage tokenStorage,
    String? siteBaseUrl,
    bool? enableLogging,
    Duration? defaultTimeout,
  })  : _client = client ?? http.Client(),
        _defaultHeaders = defaultHeaders ??
            const {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
        _tokenStorage = tokenStorage,
        _siteBaseUrl = siteBaseUrl ?? FlavorConfig.instance.siteBaseUrl,
        _enableLogging = enableLogging ?? FlavorConfig.instance.enableLogging,
        _defaultTimeout = defaultTimeout ?? _defaultRequestTimeout;

  final http.Client _client;
  final Map<String, String> _defaultHeaders;
  final ITokenStorage _tokenStorage;
  final String _siteBaseUrl;
  final bool _enableLogging;
  final Duration _defaultTimeout;
  final StreamController<void> _sessionExpiredController =
      StreamController<void>.broadcast();

  /// Stream that emits when an authenticated request receives 401.
  Stream<void> get sessionExpired => _sessionExpiredController.stream;

  Future<Map<String, String>> get _authorizationHeader async {
    final token = await _tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      return {'Authorization': 'Bearer $token'};
    }
    return const {};
  }

  /// Make GET request.
  Future<http.Response> get(
    String url, {
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final fullUrl = buildUrl(url, queryParams);
    final request = http.Request('GET', Uri.parse(fullUrl));
    await buildHeader(request, headers);
    return executeRequest(request, timeout: timeout);
  }

  /// Make POST request.
  Future<http.Response> post(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final fullUrl = buildUrl(url, queryParams);
    final request = http.Request('POST', Uri.parse(fullUrl));
    await buildHeader(request, headers);

    if (body != null) {
      final contentType = headers?['Content-Type'] ??
          _defaultHeaders['Content-Type'] ??
          'application/json';
      request.body = encodeBody(body, contentType);
    }

    return executeRequest(request, timeout: timeout);
  }

  /// Make PUT request.
  Future<http.Response> put(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final fullUrl = buildUrl(url, queryParams);
    final request = http.Request('PUT', Uri.parse(fullUrl));
    await buildHeader(request, headers);

    if (body != null) {
      final contentType = headers?['Content-Type'] ??
          _defaultHeaders['Content-Type'] ??
          'application/json';
      request.body = encodeBody(body, contentType);
    }

    return executeRequest(request, timeout: timeout);
  }

  /// Make PATCH request.
  Future<http.Response> patch(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final fullUrl = buildUrl(url, queryParams);
    final request = http.Request('PATCH', Uri.parse(fullUrl));
    await buildHeader(request, headers);

    if (body != null) {
      final contentType = headers?['Content-Type'] ??
          _defaultHeaders['Content-Type'] ??
          'application/json';
      request.body = encodeBody(body, contentType);
    }

    return executeRequest(request, timeout: timeout);
  }

  /// Make DELETE request.
  Future<http.Response> delete(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final fullUrl = buildUrl(url, queryParams);
    final request = http.Request('DELETE', Uri.parse(fullUrl));
    await buildHeader(request, headers);

    if (body != null) {
      final contentType = headers?['Content-Type'] ??
          _defaultHeaders['Content-Type'] ??
          'application/json';
      request.body = encodeBody(body, contentType);
    }

    return executeRequest(request, timeout: timeout);
  }

  /// Execute request with timeout and 401 session-expiry detection.
  Future<http.Response> executeRequest(
    http.Request request, {
    Duration? timeout,
  }) async {
    final effectiveTimeout = timeout ?? _defaultTimeout;
    if (_enableLogging) {
      debugPrint('[HTTP] ${request.method} ${request.url}');
    }

    try {
      final streamedResponse = await _client
          .send(request)
          .timeout(
            effectiveTimeout,
            onTimeout: () => throw http.ClientException('Request timed out'),
          );
      final response = await http.Response.fromStream(streamedResponse);

      if (_enableLogging) {
        debugPrint('[HTTP] ${response.statusCode} ${request.url}');
      }

      final hadAuthHeader = request.headers.containsKey('Authorization');
      if (response.statusCode == 401 && hadAuthHeader) {
        await _tokenStorage.clearTokens();
        if (!_sessionExpiredController.isClosed) {
          _sessionExpiredController.add(null);
        }
      }

      return response;
    } catch (error) {
      if (_enableLogging) {
        debugPrint('[HTTP ERROR] ${request.method} ${request.url} -> $error');
      }
      rethrow;
    }
  }

  /// Encode body based on content type.
  String encodeBody(Map<String, dynamic> body, String contentType) {
    switch (contentType) {
      case 'application/x-www-form-urlencoded':
        return Uri(
          queryParameters: body.map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ).query;
      case 'application/json':
      default:
        return jsonEncode(body);
    }
  }

  /// Build headers for request.
  Future<void> buildHeader(
    http.Request request,
    Map<String, String>? headers,
  ) async {
    request.headers.addAll(_defaultHeaders);
    if (!kIsWeb && _siteBaseUrl.isNotEmpty) {
      request.headers['Origin'] = _siteBaseUrl;
    }
    request.headers.addAll(await _authorizationHeader);
    if (headers != null) {
      request.headers.addAll(headers);
    }
  }

  /// Build complete URL with query parameters.
  String buildUrl(String url, Map<String, dynamic>? queryParams) {
    if (queryParams == null || queryParams.isEmpty) {
      return url;
    }

    final uri = Uri.parse(url);
    final merged = <String, String>{
      ...uri.queryParameters,
      ...queryParams.map((key, value) => MapEntry(key, value.toString())),
    };
    return uri.replace(queryParameters: merged).toString();
  }

  /// Dispose resources.
  void dispose() {
    _sessionExpiredController.close();
    _client.close();
  }
}
