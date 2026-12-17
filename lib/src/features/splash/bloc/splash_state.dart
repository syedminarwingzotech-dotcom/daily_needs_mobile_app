import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/general_settings.dart';

class SplashState extends Equatable {
  const SplashState({
    this.status = SplashStatus.initial,
    this.apiHealthy = true,
    this.settings,
    this.isAuthenticated = false,
    this.welcomeSeen = false,
  });

  final SplashStatus status;
  final bool apiHealthy;
  final GeneralSettings? settings;
  final bool isAuthenticated;
  final bool welcomeSeen;

  SplashState copyWith({
    SplashStatus? status,
    bool? apiHealthy,
    GeneralSettings? settings,
    bool? isAuthenticated,
    bool? welcomeSeen,
  }) {
    return SplashState(
      status: status ?? this.status,
      apiHealthy: apiHealthy ?? this.apiHealthy,
      settings: settings ?? this.settings,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      welcomeSeen: welcomeSeen ?? this.welcomeSeen,
    );
  }

  @override
  List<Object?> get props => [
        status,
        apiHealthy,
        settings,
        isAuthenticated,
        welcomeSeen,
      ];
}
