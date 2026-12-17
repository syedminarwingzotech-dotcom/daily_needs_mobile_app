import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';

abstract class CountryCurrencyEvent extends Equatable {
  const CountryCurrencyEvent();

  @override
  List<Object?> get props => [];
}

class CountryOptionsHydrated extends CountryCurrencyEvent {
  const CountryOptionsHydrated({
    required this.options,
    this.saved,
  });

  final List<CountryCurrencyOption> options;
  final CountryCurrencyOption? saved;

  @override
  List<Object?> get props => [options, saved];
}

class CountrySelected extends CountryCurrencyEvent {
  const CountrySelected(this.option);

  final CountryCurrencyOption option;

  @override
  List<Object?> get props => [option];
}
