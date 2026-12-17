import 'dart:async';
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/bloc/authentication_event.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/bloc/authentication_state.dart';

/// BLoC managing app-wide authentication session state (matching `sca-mobile-app`).
class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc({
    required ITokenStorage tokenStorage,
    required HttpClient httpClient,
  })  : _tokenStorage = tokenStorage,
        super(const AuthenticationState()) {
    on<AuthenticationSessionRestored>(_onSessionRestored);
    on<AuthenticationSignedIn>(_onSignedIn);
    on<AuthenticationLogoutRequested>(_onLogoutRequested);
    on<AuthenticationSessionExpiredReceived>(_onSessionExpiredReceived);
    on<AuthenticationExpiredNoticeCleared>(_onExpiredNoticeCleared);

    _expiredSub = httpClient.sessionExpired.listen((_) {
      add(const AuthenticationSessionExpiredReceived());
    });
  }

  final ITokenStorage _tokenStorage;
  StreamSubscription<void>? _expiredSub;

  void _onSessionRestored(
    AuthenticationSessionRestored event,
    Emitter<AuthenticationState> emit,
  ) {
    emit(
      state.copyWith(
        status: event.session.isAuthenticated
            ? AuthenticationStatus.authenticated
            : AuthenticationStatus.unauthenticated,
        user: event.session.user,
        clearUser: !event.session.isAuthenticated,
        clearError: true,
      ),
    );
  }

  Future<void> _onSignedIn(
    AuthenticationSignedIn event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    await _tokenStorage.setAccessToken(event.accessToken);
    if (event.refreshToken != null && event.refreshToken!.isNotEmpty) {
      await _tokenStorage.setRefreshToken(event.refreshToken!);
    }
    await _tokenStorage.setUserJson(jsonEncode(event.user.toJson()));

    emit(
      AuthenticationState(
        status: AuthenticationStatus.authenticated,
        user: event.user,
      ),
    );
  }

  Future<void> _onLogoutRequested(
    AuthenticationLogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    await _tokenStorage.clearTokens();
    emit(
      const AuthenticationState(
        status: AuthenticationStatus.unauthenticated,
      ),
    );
  }

  void _onSessionExpiredReceived(
    AuthenticationSessionExpiredReceived event,
    Emitter<AuthenticationState> emit,
  ) {
    emit(
      const AuthenticationState(
        status: AuthenticationStatus.unauthenticated,
        sessionExpiredNotice: true,
      ),
    );
  }

  void _onExpiredNoticeCleared(
    AuthenticationExpiredNoticeCleared event,
    Emitter<AuthenticationState> emit,
  ) {
    if (state.sessionExpiredNotice) {
      emit(state.copyWith(sessionExpiredNotice: false));
    }
  }

  @override
  Future<void> close() {
    _expiredSub?.cancel();
    return super.close();
  }
}
