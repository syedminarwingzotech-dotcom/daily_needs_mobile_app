import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/home_repository.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/bloc/home_event.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/bloc/home_state.dart';

/// BLoC managing dynamic Admin-configured Home sections (`GET /home-page/minimal`
/// + lazy per-section `GET /home-page/sections/:id`).
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required IHomeRepository homeRepository})
      : _homeRepository = homeRepository,
        super(const HomeState()) {
    on<HomeStarted>(_onLoadShells);
    on<HomeRefreshed>(_onRefreshShells);
    on<HomeSectionRequested>(_onSectionRequested);
  }

  final IHomeRepository _homeRepository;

  static const int _initialEagerSectionCount = 3;

  Future<void> _onLoadShells(
    HomeStarted event,
    Emitter<HomeState> emit,
  ) async {
    if (state.status.isLoading) return;
    await _fetchShellsAndInitialSections(emit, resetSections: false);
  }

  Future<void> _onRefreshShells(
    HomeRefreshed event,
    Emitter<HomeState> emit,
  ) async {
    await _fetchShellsAndInitialSections(emit, resetSections: true);
  }

  Future<void> _fetchShellsAndInitialSections(
    Emitter<HomeState> emit, {
    required bool resetSections,
  }) async {
    emit(
      state.copyWith(
        status: ApiRequestStatus.progress,
        clearError: true,
        sectionsById: resetSections ? const {} : state.sectionsById,
        sectionStatusById:
            resetSections ? const {} : state.sectionStatusById,
        sectionErrorsById:
            resetSections ? const {} : state.sectionErrorsById,
      ),
    );

    final result = await _homeRepository.getHomePageMinimal();

    switch (result) {
      case Failure<List<HomeSectionShell>>(error: final err):
        emit(
          state.copyWith(
            status: ApiRequestStatus.failure,
            errorMessage: err.message,
          ),
        );
      case Success<List<HomeSectionShell>>(data: final shells):
        final initialIds = shells
            .take(_initialEagerSectionCount)
            .map((s) => s.id)
            .toList();

        final loadingStatus = Map<int, ApiRequestStatus>.from(
          state.sectionStatusById,
        );
        for (final id in initialIds) {
          loadingStatus[id] = ApiRequestStatus.progress;
        }

        emit(
          state.copyWith(
            status: ApiRequestStatus.success,
            shells: shells,
            sectionStatusById: loadingStatus,
          ),
        );

        if (initialIds.isNotEmpty) {
          await _fetchSectionsBatch(initialIds, emit);
        }
    }
  }

  Future<void> _fetchSectionsBatch(
    List<int> ids,
    Emitter<HomeState> emit,
  ) async {
    final results = await Future.wait(
      ids.map((id) async => MapEntry(id, await _homeRepository.getHomePageSectionById(id))),
    );

    final nextData = Map<int, HomeSectionData>.from(state.sectionsById);
    final nextStatus = Map<int, ApiRequestStatus>.from(state.sectionStatusById);
    final nextErrors = Map<int, String>.from(state.sectionErrorsById);

    for (final entry in results) {
      switch (entry.value) {
        case Success<HomeSectionData>(data: final sectionData):
          nextData[entry.key] = sectionData;
          nextStatus[entry.key] = ApiRequestStatus.success;
          nextErrors.remove(entry.key);
        case Failure<HomeSectionData>(error: final err):
          nextStatus[entry.key] = ApiRequestStatus.failure;
          nextErrors[entry.key] = err.message;
      }
    }

    emit(
      state.copyWith(
        sectionsById: nextData,
        sectionStatusById: nextStatus,
        sectionErrorsById: nextErrors,
      ),
    );
  }

  Future<void> _onSectionRequested(
    HomeSectionRequested event,
    Emitter<HomeState> emit,
  ) async {
    final id = event.sectionId;
    final currentStatus = state.statusForSection(id);
    if (currentStatus.isLoading || currentStatus.isSuccess) {
      return;
    }

    final nextStatus = Map<int, ApiRequestStatus>.from(state.sectionStatusById)
      ..[id] = ApiRequestStatus.progress;
    emit(state.copyWith(sectionStatusById: nextStatus));

    final result = await _homeRepository.getHomePageSectionById(id);
    final updatedData = Map<int, HomeSectionData>.from(state.sectionsById);
    final updatedStatus =
        Map<int, ApiRequestStatus>.from(state.sectionStatusById);
    final updatedErrors = Map<int, String>.from(state.sectionErrorsById);

    switch (result) {
      case Success<HomeSectionData>(data: final data):
        updatedData[id] = data;
        updatedStatus[id] = ApiRequestStatus.success;
        updatedErrors.remove(id);
      case Failure<HomeSectionData>(error: final err):
        updatedStatus[id] = ApiRequestStatus.failure;
        updatedErrors[id] = err.message;
    }

    emit(
      state.copyWith(
        sectionsById: updatedData,
        sectionStatusById: updatedStatus,
        sectionErrorsById: updatedErrors,
      ),
    );
  }
}
