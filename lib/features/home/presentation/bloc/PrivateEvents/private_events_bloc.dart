import 'package:event_tap/features/home/domain/usecases/get_private_event_usecase.dart';
import 'package:event_tap/features/home/domain/usecases/refresh_private_events_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'private_events_event.dart';
import 'private_events_state.dart';

class PrivateEventsBloc extends Bloc<PrivateEventsEvent, PrivateEventsState> {
  PrivateEventsBloc({
    required GetPrivateEventUsecase getPrivateEventUsecase,
    required RefreshPrivateEventsUseCase refreshPrivateEventsUseCase,
  }) : _getPrivateEventUsecase = getPrivateEventUsecase,
       _refreshPrivateEventsUseCase = refreshPrivateEventsUseCase,
       super(const PrivateEventsInitial()) {
    on<FetchPrivateEvents>(_onFetchPrivateEvents);
    on<LoadMorePrivateEvents>(_onLoadMorePrivateEvents);
    on<RefreshPrivateEvents>(_onRefreshPrivateEvents);
  }

  final GetPrivateEventUsecase _getPrivateEventUsecase;
  final RefreshPrivateEventsUseCase _refreshPrivateEventsUseCase;
  int? _categoryId;
  String? _text;
  int? _cityId;
  String? _from;
  String? _to;
  String? _longitude;
  String? _latitude;

  Future<void> _onFetchPrivateEvents(
    FetchPrivateEvents event,
    Emitter<PrivateEventsState> emit,
  ) async {
    emit(const PrivateEventsLoading());

    _categoryId = event.categoryId;
    _text = event.text;
    _cityId = event.cityId;
    _from = event.from;
    _to = event.to;
    _longitude = event.longitude;
    _latitude = event.latitude;

    final result = await _getPrivateEventUsecase(
      page: event.page,
      categoryId: _categoryId,
      text: _text,
      cityId: _cityId,
      from: _from,
      to: _to,
      longitude: _longitude,
      latitude: _latitude,
    );

    result.fold((failure) => emit(PrivateEventsFailure(failure.message)), (
      pageResult,
    ) {
      if (pageResult.events.isEmpty) {
        emit(const PrivateEventsEmpty());
      } else {
        emit(
          PrivateEventsSuccess(
            events: pageResult.events,
            hasReachedMax: pageResult.hasReachedMax,
            currentPage: pageResult.currentPage,
          ),
        );
      }
    });
  }

  Future<void> _onLoadMorePrivateEvents(
    LoadMorePrivateEvents event,
    Emitter<PrivateEventsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! PrivateEventsSuccess || currentState.hasReachedMax) {
      return;
    }

    emit(PrivateEventsLoadingMore(currentState.events));

    final nextPage = currentState.currentPage + 1;
    final result = await _getPrivateEventUsecase(
      page: nextPage,
      categoryId: _categoryId,
      text: _text,
      cityId: _cityId,
      from: _from,
      to: _to,
      longitude: _longitude,
      latitude: _latitude,
    );

    result.fold((failure) => emit(PrivateEventsFailure(failure.message)), (
      pageResult,
    ) {
      if (pageResult.events.isEmpty) {
        emit(currentState.copyWith(hasReachedMax: true));
      } else {
        emit(
          PrivateEventsSuccess(
            events: [...currentState.events, ...pageResult.events],
            hasReachedMax: pageResult.hasReachedMax,
            currentPage: pageResult.currentPage,
          ),
        );
      }
    });
  }

  Future<void> _onRefreshPrivateEvents(
    RefreshPrivateEvents event,
    Emitter<PrivateEventsState> emit,
  ) async {
    final result = await _refreshPrivateEventsUseCase(
      page: 1,
      categoryId: _categoryId,
      text: _text,
      cityId: _cityId,
      from: _from,
      to: _to,
      longitude: _longitude,
      latitude: _latitude,
    );

    result.fold((failure) => emit(PrivateEventsFailure(failure.message)), (
      pageResult,
    ) {
      emit(
        PrivateEventsSuccess(
          events: pageResult.events,
          hasReachedMax: pageResult.hasReachedMax,
          currentPage: pageResult.currentPage,
        ),
      );
    });
  }
}
