import 'package:equatable/equatable.dart';

abstract class SplashEvent extends Equatable {
  const SplashEvent();

  @override
  List<Object?> get props => [];
}

class SplashBootstrapRequested extends SplashEvent {
  const SplashBootstrapRequested();
}

class SplashWelcomeMarkedSeen extends SplashEvent {
  const SplashWelcomeMarkedSeen();
}
