import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';

class CountryCurrencyOption extends Equatable {
  const CountryCurrencyOption({
    required this.countryId,
    required this.countryName,
    required this.countryCode,
    this.currencyId,
    required this.currencyCode,
    required this.currencySymbol,
    this.exchangeRate = 1.0,
  });

  final int countryId;
  final String countryName;
  final String countryCode;
  final int? currencyId;
  final String currencyCode;
  final String currencySymbol;
  final double exchangeRate;

  factory CountryCurrencyOption.fromJson(Map<String, dynamic> json) {
    return CountryCurrencyOption(
      countryId: (json['countryId'] as num?)?.toInt() ?? 0,
      countryName: ((json['countryName'] as String?) ?? '').toTitleCase(),
      countryCode: (json['countryCode'] as String?) ?? '',
      currencyId: (json['currencyId'] as num?)?.toInt(),
      currencyCode: (json['currencyCode'] as String?) ?? 'USD',
      currencySymbol: (json['currencySymbol'] as String?) ?? '\$',
      exchangeRate: (json['exchangeRate'] as num?)?.toDouble() ?? 1.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'countryId': countryId,
        'countryName': countryName,
        'countryCode': countryCode,
        'currencyId': currencyId,
        'currencyCode': currencyCode,
        'currencySymbol': currencySymbol,
        'exchangeRate': exchangeRate,
      };

  String get displayLabel => '$countryName | $currencyCode';

  @override
  List<Object?> get props => [
        countryId,
        countryName,
        countryCode,
        currencyId,
        currencyCode,
        currencySymbol,
        exchangeRate,
      ];
}
