import 'package:flutter/foundation.dart';

import 'package:daily_needs_mobile_app/src/core/constants/api_endpoints.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_config.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/api_response.dart';

/// Data provider handling raw HTTP calls for startup configuration & health.
class StartupProvider {
  const StartupProvider({required HttpClient httpClient})
    : _httpClient = httpClient;

  final HttpClient _httpClient;

  Future<ApiResponse> checkHealth() async {
    try {
      final response = await _httpClient.get(
        '$apiBaseUrl${ApiEndpoints.health}',
        timeout: const Duration(seconds: 5),
      );
      debugPrint('Health check response: ${response.body}');
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse.fromHttpResponse(
          response.body,
          statusCode: response.statusCode,
        );
      }
      throw APIError.fromHttpResponse(response.statusCode, response.body);
    } on Exception catch (e) {
      if (e is APIError) rethrow;
      throw APIError.fromException(e);
    }
  }

  Future<ApiResponse> getGeneralSettings() async {
    try {
      final response = await _httpClient.get(
        '$apiBaseUrl${ApiEndpoints.generalSettings}',
      );
      debugPrint('General settings response: ${response.body}');
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse.fromHttpResponse(
          response.body,
          statusCode: response.statusCode,
        );
      }
      throw APIError.fromHttpResponse(response.statusCode, response.body);
    } on Exception catch (e) {
      if (e is APIError) rethrow;
      throw APIError.fromException(e);
    }
  }

  Future<ApiResponse> getCountryOptions() async {
    try {
      final response = await _httpClient.get(
        '$apiBaseUrl${ApiEndpoints.countryOptions}',
      );
      debugPrint('Country options response: ${response.body}');
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse.fromHttpResponse(
          response.body,
          statusCode: response.statusCode,
        );
      }
      throw APIError.fromHttpResponse(response.statusCode, response.body);
    } on Exception catch (e) {
      if (e is APIError) rethrow;
      throw APIError.fromException(e);
    }
  }
}
