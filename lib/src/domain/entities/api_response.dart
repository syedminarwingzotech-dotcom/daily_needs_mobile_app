import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';

/// Standard response envelope returned by `ecommerce-api`.
@immutable
class ApiResponse {
  const ApiResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  final String status;
  final int statusCode;
  final String message;
  final dynamic data;

  bool get isSuccess => status.toUpperCase() == 'SUCCESS';

  factory ApiResponse.fromHttpResponse(
    String responseBody, {
    int statusCode = 200,
  }) {
    try {
      final responseData = jsonDecode(responseBody) as Map<String, dynamic>;
      return ApiResponse.fromMap(responseData, statusCode: statusCode);
    } on Exception catch (e) {
      throw APIError(message: e.toString(), code: 'PARSE_ERROR');
    }
  }

  factory ApiResponse.fromMap(
    Map<String, dynamic> map, {
    int statusCode = 200,
  }) {
    return ApiResponse(
      status: (map['status'] as String?) ??
          (map['success'] == true ? 'SUCCESS' : 'ERROR'),
      statusCode: (map['statusCode'] as num?)?.toInt() ?? statusCode,
      message: (map['message'] as String?) ?? '',
      data: map['data'],
    );
  }
}
