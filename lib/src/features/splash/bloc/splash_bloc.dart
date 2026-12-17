import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_bloc.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_event.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/general_settings.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/bloc/authentication_bloc.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/bloc/authentication_event.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_event.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_state.dart';

/// BLoC managing Splash (AU-01) configuration loading and session restoration.
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc({
    required IStartupRepository startupRepository,
    required AuthenticationBloc authenticationBloc,
    required CountryCurrencyBloc countryCurrencyBloc,
  })  : _startupRepository = startupRepository,
        _authenticationBloc = authenticationBloc,
        _countryCurrencyBloc = countryCurrencyBloc,
        super(const SplashState()) {
    on<SplashBootstrapRequested>(_onBootstrapRequested);
    on<SplashWelcomeMarkedSeen>(_onWelcomeMarkedSeen);
  }

  final IStartupRepository _startupRepository;
  final AuthenticationBloc _authenticationBloc;
  final CountryCurrencyBloc _countryCurrencyBloc;

  Future<void> _onBootstrapRequested(
    SplashBootstrapRequested event,
    Emitter<SplashState> emit,
  ) async {
    emit(state.copyWith(status: SplashStatus.loading));

    final results = await Future.wait<dynamic>([
      _startupRepository.checkHealth(),
      _startupRepository.fetchGeneralSettings(),
      _startupRepository.fetchCountryOptions(),
      _startupRepository.restoreSession(),
    ]);

    final healthResult = results[0] as Result<bool>;
    final settingsResult = results[1] as Result<GeneralSettings>;
    final countryResult = results[2] as Result<List<CountryCurrencyOption>>;
    final restoredSession = results[3] as RestoredSession;

    final isHealthy = switch (healthResult) {
      Success<bool>(data: final ok) => ok,
      Failure<bool>() => false,
    };

    final settings = switch (settingsResult) {
      Success<GeneralSettings>(data: final data) => data,
      Failure<GeneralSettings>() => null,
    };

    final countryOptions = switch (countryResult) {
      Success<List<CountryCurrencyOption>>(data: final list) => list,
      Failure<List<CountryCurrencyOption>>() => const <CountryCurrencyOption>[],
    };

    _authenticationBloc.add(AuthenticationSessionRestored(restoredSession));

    final savedCountry = _startupRepository.getSavedCountry();
    _countryCurrencyBloc.add(
      CountryOptionsHydrated(options: countryOptions, saved: savedCountry),
    );

    if (isClosed) return;
    emit(
      SplashState(
        status: SplashStatus.ready,
        apiHealthy: isHealthy,
        settings: settings,
        isAuthenticated: restoredSession.isAuthenticated,
        welcomeSeen: _startupRepository.getWelcomeSeen(),
      ),
    );
  }

  Future<void> _onWelcomeMarkedSeen(
    SplashWelcomeMarkedSeen event,
    Emitter<SplashState> emit,
  ) async {
    await _startupRepository.setWelcomeSeen(true);
    if (!isClosed) {
      emit(state.copyWith(welcomeSeen: true));
    }
  }
}
