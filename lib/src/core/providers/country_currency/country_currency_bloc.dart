import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_event.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_state.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

/// BLoC managing selected delivery country and active currency.
class CountryCurrencyBloc
    extends Bloc<CountryCurrencyEvent, CountryCurrencyState> {
  CountryCurrencyBloc(this._startupRepository)
      : super(const CountryCurrencyState()) {
    on<CountryOptionsHydrated>(_onHydrated);
    on<CountrySelected>(_onCountrySelected);
  }

  final IStartupRepository _startupRepository;

  void _onHydrated(
    CountryOptionsHydrated event,
    Emitter<CountryCurrencyState> emit,
  ) {
    final resolved = event.saved ??
        (event.options.isNotEmpty ? event.options.first : null);
    emit(CountryCurrencyState(options: event.options, selected: resolved));
  }

  Future<void> _onCountrySelected(
    CountrySelected event,
    Emitter<CountryCurrencyState> emit,
  ) async {
    emit(state.copyWith(selected: event.option));
    await _startupRepository.saveSelectedCountry(event.option);
  }
}
