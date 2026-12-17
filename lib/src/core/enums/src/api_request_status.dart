/// Enumeration for API request status states used across feature BLoCs.
enum ApiRequestStatus {
  /// Initial state - no request has been made yet.
  initial,

  /// Request is in progress - loading state.
  progress,

  /// Request completed successfully.
  success,

  /// Request failed with an error.
  failure,
}

/// Extension helpers for [ApiRequestStatus].
extension ApiRequestStatusExtension on ApiRequestStatus {
  bool get isInitial => this == ApiRequestStatus.initial;
  bool get isLoading => this == ApiRequestStatus.progress;
  bool get isSuccess => this == ApiRequestStatus.success;
  bool get isFailure => this == ApiRequestStatus.failure;
  bool get isCompleted =>
      this == ApiRequestStatus.success || this == ApiRequestStatus.failure;
}
