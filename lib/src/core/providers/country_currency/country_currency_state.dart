import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';

class CountryCurrencyState extends Equatable {
  const CountryCurrencyState({
    this.options = const [],
    this.selected,
  });

  final List<CountryCurrencyOption> options;
  final CountryCurrencyOption? selected;

  CountryCurrencyOption get active =>
      selected ??
      const CountryCurrencyOption(
        countryId: 0,
        countryName: 'United States',
        countryCode: 'US',
        currencyCode: 'USD',
        currencySymbol: '\$',
        exchangeRate: 1.0,
      );

  String formatPrice(num amount, {bool alreadyConverted = false}) {
    final option = active;
    final value = alreadyConverted
        ? amount.toDouble()
        : amount.toDouble() * option.exchangeRate;
    final formatted = NumberFormat('#,##0.00').format(value);
    return '${option.currencySymbol}$formatted';
  }

  CountryCurrencyState copyWith({
    List<CountryCurrencyOption>? options,
    CountryCurrencyOption? selected,
  }) {
    return CountryCurrencyState(
      options: options ?? this.options,
      selected: selected ?? this.selected,
    );
  }

  @override
  List<Object?> get props => [options, selected];
}
