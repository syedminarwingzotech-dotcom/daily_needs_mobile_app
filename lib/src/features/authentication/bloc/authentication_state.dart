import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/user_profile.dart';

class AuthenticationState extends Equatable {
  const AuthenticationState({
    this.status = AuthenticationStatus.unknown,
    this.user,
    this.isLoading = false,
    this.error,
    this.sessionExpiredNotice = false,
  });

  final AuthenticationStatus status;
  final UserProfile? user;
  final bool isLoading;
  final String? error;
  final bool sessionExpiredNotice;

  bool get isAuthenticated => status.isAuthenticated;
  bool get isUnauthenticated => status.isUnauthenticated;
  bool get isUnknown => status.isUnknown;

  AuthenticationState copyWith({
    AuthenticationStatus? status,
    UserProfile? user,
    bool? isLoading,
    String? error,
    bool? sessionExpiredNotice,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return AuthenticationState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      sessionExpiredNotice: sessionExpiredNotice ?? this.sessionExpiredNotice,
    );
  }

  @override
  List<Object?> get props => [
        status,
        user,
        isLoading,
        error,
        sessionExpiredNotice,
      ];
}
