import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';

/// Sealed class representing the result of a repository operation.
sealed class Result<T> {}

/// Success result containing data.
class Success<T> extends Result<T> {
  Success(this.data);

  final T data;
}

/// Failure result containing an [APIError].
class Failure<T> extends Result<T> {
  Failure(this.error);

  final APIError error;
}
