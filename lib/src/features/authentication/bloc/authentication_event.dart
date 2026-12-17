import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/domain/entities/user_profile.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object?> get props => [];
}

class AuthenticationSessionRestored extends AuthenticationEvent {
  const AuthenticationSessionRestored(this.session);

  final RestoredSession session;

  @override
  List<Object?> get props => [session];
}

class AuthenticationSignedIn extends AuthenticationEvent {
  const AuthenticationSignedIn({
    required this.accessToken,
    this.refreshToken,
    required this.user,
  });

  final String accessToken;
  final String? refreshToken;
  final UserProfile user;

  @override
  List<Object?> get props => [accessToken, refreshToken, user];
}

class AuthenticationLogoutRequested extends AuthenticationEvent {
  const AuthenticationLogoutRequested();
}

class AuthenticationSessionExpiredReceived extends AuthenticationEvent {
  const AuthenticationSessionExpiredReceived();
}

class AuthenticationExpiredNoticeCleared extends AuthenticationEvent {
  const AuthenticationExpiredNoticeCleared();
}
