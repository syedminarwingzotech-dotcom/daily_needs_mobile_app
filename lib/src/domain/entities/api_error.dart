import 'dart:convert';
import 'dart:io';

import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/core/constants/error_codes.dart';

/// API error entity representing HTTP, server, and network errors.
class APIError extends Equatable implements Exception {
  const APIError({
    required this.message,
    this.statusCode,
    this.code,
  });

  final String message;
  final int? statusCode;
  final String? code;

  factory APIError.timeout() => const APIError(
        message: 'Connection timed out. Please check your internet and retry.',
        code: ErrorCodes.timeout,
      );

  factory APIError.networkError([String? message]) => APIError(
        message: message ??
            'Unable to reach Daily Needs servers. Please check your connection.',
        statusCode: 503,
        code: ErrorCodes.networkError,
      );

  factory APIError.fromHttpResponse(int statusCode, String responseBody) {
    var message = 'Something went wrong.';
    try {
      final decoded = jsonDecode(responseBody);
      if (decoded is Map<String, dynamic>) {
        final raw = decoded['message'] ?? decoded['error'];
        if (raw is String && raw.trim().isNotEmpty) {
          message = raw.trim();
        }
      }
    } catch (_) {
      if (responseBody.trim().isNotEmpty) {
        message = responseBody.trim();
      }
    }

    return APIError(
      message: message,
      statusCode: statusCode,
      code: 'HTTP_$statusCode',
    );
  }

  factory APIError.fromException(Exception e) {
    if (e is APIError) return e;
    if (e is SocketException) {
      return APIError.networkError();
    }
    if (e is FormatException) {
      return APIError(
        message: e.message,
        statusCode: 400,
        code: ErrorCodes.formatError,
      );
    }
    if (e is HttpException) {
      return APIError(
        message: e.message,
        statusCode: 502,
        code: ErrorCodes.httpError,
      );
    }
    return APIError(
      message: e.toString(),
      statusCode: 500,
      code: ErrorCodes.exception,
    );
  }

  @override
  List<Object?> get props => [message, statusCode, code];
}
