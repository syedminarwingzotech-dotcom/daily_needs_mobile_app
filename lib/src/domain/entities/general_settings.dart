import 'package:equatable/equatable.dart';

class CountryShippingRule extends Equatable {
  const CountryShippingRule({
    required this.id,
    required this.minimumAmount,
    required this.maximumAmount,
    required this.shippingFee,
    required this.countryId,
  });

  final int id;
  final double minimumAmount;
  final double maximumAmount;
  final double shippingFee;
  final int countryId;

  factory CountryShippingRule.fromJson(Map<String, dynamic> json) {
    return CountryShippingRule(
      id: (json['id'] as num?)?.toInt() ?? 0,
      minimumAmount: (json['minimumAmount'] as num?)?.toDouble() ?? 0,
      maximumAmount: (json['maximumAmount'] as num?)?.toDouble() ?? 0,
      shippingFee: (json['shippingFee'] as num?)?.toDouble() ?? 0,
      countryId: (json['countryId'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'minimumAmount': minimumAmount,
        'maximumAmount': maximumAmount,
        'shippingFee': shippingFee,
        'countryId': countryId,
      };

  @override
  List<Object?> get props => [id, minimumAmount, maximumAmount, shippingFee, countryId];
}

class GeneralSettings extends Equatable {
  const GeneralSettings({
    this.logoImage,
    this.favIcon,
    this.phone,
    this.email,
    this.currencyCode = 'USD',
    this.currencySymbol = '\$',
    this.currencyPosition = 1,
    this.exchangeRate = 1.0,
    this.aboutUs,
    this.countryShipping = const [],
  });

  final String? logoImage;
  final String? favIcon;
  final String? phone;
  final String? email;
  final String currencyCode;
  final String currencySymbol;
  final int currencyPosition;
  final double exchangeRate;
  final String? aboutUs;
  final List<CountryShippingRule> countryShipping;

  factory GeneralSettings.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] is Map<String, dynamic>)
        ? json['data'] as Map<String, dynamic>
        : json;
    final logo = data['logo'] as Map<String, dynamic>?;
    final contact = data['contact'] as Map<String, dynamic>?;
    final currency = data['currency'] as Map<String, dynamic>?;
    final general = data['general_settings'] as Map<String, dynamic>?;
    final shippingRaw = data['countryShipping'] as List<dynamic>?;

    return GeneralSettings(
      logoImage: logo?['image'] as String?,
      favIcon: logo?['favIcon'] as String?,
      phone: contact?['phone'] as String?,
      email: contact?['email'] as String?,
      currencyCode: (currency?['currency'] as String?) ?? 'USD',
      currencySymbol: (currency?['symbol'] as String?) ?? '\$',
      currencyPosition: (currency?['position'] as num?)?.toInt() ?? 1,
      exchangeRate: (currency?['exchange_rate'] as num?)?.toDouble() ?? 1.0,
      aboutUs: general?['about_us'] as String?,
      countryShipping: shippingRaw
              ?.whereType<Map<String, dynamic>>()
              .map(CountryShippingRule.fromJson)
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() => {
        'logo': {'image': logoImage, 'favIcon': favIcon},
        'contact': {'phone': phone, 'email': email},
        'currency': {
          'currency': currencyCode,
          'symbol': currencySymbol,
          'position': currencyPosition,
          'exchange_rate': exchangeRate,
        },
        'general_settings': {'about_us': aboutUs},
        'countryShipping': countryShipping.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [
        logoImage,
        favIcon,
        phone,
        email,
        currencyCode,
        currencySymbol,
        currencyPosition,
        exchangeRate,
        aboutUs,
        countryShipping,
      ];
}
