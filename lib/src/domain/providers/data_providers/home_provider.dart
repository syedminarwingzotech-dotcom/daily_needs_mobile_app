import 'package:daily_needs_mobile_app/src/core/constants/api_endpoints.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_config.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/api_response.dart';

/// Data provider handling HTTP calls for dynamic Admin-configured Home sections.
class HomeProvider {
  const HomeProvider({required HttpClient httpClient})
      : _httpClient = httpClient;

  final HttpClient _httpClient;

  Future<ApiResponse> getHomePageMinimal() async {
    try {
      final response = await _httpClient.get(
        '$apiBaseUrl${ApiEndpoints.homePageMinimal}',
      );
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

  Future<ApiResponse> getHomePageSectionById(int id) async {
    try {
      final response = await _httpClient.get(
        '$apiBaseUrl${ApiEndpoints.homePageSectionById(id)}',
      );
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
