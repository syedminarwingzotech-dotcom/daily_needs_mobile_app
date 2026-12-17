import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeStarted extends HomeEvent {
  const HomeStarted();
}

class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}

class HomeSectionRequested extends HomeEvent {
  const HomeSectionRequested(this.sectionId);

  final int sectionId;

  @override
  List<Object?> get props => [sectionId];
}
