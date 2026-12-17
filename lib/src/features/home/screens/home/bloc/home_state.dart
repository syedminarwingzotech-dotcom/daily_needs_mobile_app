import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';

class HomeState extends Equatable {
  const HomeState({
    this.status = ApiRequestStatus.initial,
    this.shells = const [],
    this.sectionsById = const {},
    this.sectionStatusById = const {},
    this.sectionErrorsById = const {},
    this.errorMessage,
  });

  final ApiRequestStatus status;
  final List<HomeSectionShell> shells;
  final Map<int, HomeSectionData> sectionsById;
  final Map<int, ApiRequestStatus> sectionStatusById;
  final Map<int, String> sectionErrorsById;
  final String? errorMessage;

  ApiRequestStatus statusForSection(int id) =>
      sectionStatusById[id] ?? ApiRequestStatus.initial;

  HomeSectionData? sectionFor(int id) => sectionsById[id];

  HomeState copyWith({
    ApiRequestStatus? status,
    List<HomeSectionShell>? shells,
    Map<int, HomeSectionData>? sectionsById,
    Map<int, ApiRequestStatus>? sectionStatusById,
    Map<int, String>? sectionErrorsById,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      status: status ?? this.status,
      shells: shells ?? this.shells,
      sectionsById: sectionsById ?? this.sectionsById,
      sectionStatusById: sectionStatusById ?? this.sectionStatusById,
      sectionErrorsById: sectionErrorsById ?? this.sectionErrorsById,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        shells,
        sectionsById,
        sectionStatusById,
        sectionErrorsById,
        errorMessage,
      ];
}
