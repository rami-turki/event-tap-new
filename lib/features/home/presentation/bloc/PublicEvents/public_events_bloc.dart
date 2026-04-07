import 'package:event_tap/features/home/domain/usecases/get_public_event_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'public_events_event.dart';
import 'public_events_state.dart';

class PublicEventsBloc extends Bloc<PublicEventsEvent, PublicEventsState> {
  PublicEventsBloc({required GetPublicEventUsecase getPublicEventUsecase})
      : _getPublicEventUsecase = getPublicEventUsecase,
        super(const PublicEventsInitial()) {
    on<FetchPublicEvents>(_onFetchPublicEvents);
    on<LoadMorePublicEvents>(_onLoadMorePublicEvents);
    on<RefreshPublicEvents>(_onRefreshPublicEvents);
  }

  final GetPublicEventUsecase _getPublicEventUsecase;

  int? _categoryId;
  String? _text;
  int? _cityId;
  String? _from;
  String? _to;
  String? _longitude;
  String? _latitude;

  Future<void> _onFetchPublicEvents(
    FetchPublicEvents event,
    Emitter<PublicEventsState> emit,
  ) async {
    emit(const PublicEventsLoading());

    _categoryId = event.categoryId;
    _text = event.text;
    _cityId = event.cityId;
    _from = event.from;
    _to = event.to;
    _longitude = event.longitude;
    _latitude = event.latitude;

    final result = await _getPublicEventUsecase(
      page: event.page,
      categoryId: _categoryId,
      text: _text,
      cityId: _cityId,
      from: _from,
      to: _to,
      longitude: _longitude,
      latitude: _latitude,
    );

    result.fold(
      (failure) => emit(PublicEventsFailure(failure.message)),
      (pageResult) {
        if (pageResult.events.isEmpty) {
          emit(const PublicEventsEmpty());
        } else {
          emit(PublicEventsSuccess(
            events: pageResult.events,
            hasReachedMax: pageResult.hasReachedMax,
            currentPage: pageResult.currentPage,
          ));
        }
      },
    );
  }

  Future<void> _onLoadMorePublicEvents(
    LoadMorePublicEvents event,
    Emitter<PublicEventsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! PublicEventsSuccess || currentState.hasReachedMax) {
      return;
    }

    emit(PublicEventsLoadingMore(currentState.events));

    final nextPage = currentState.currentPage + 1;
    final result = await _getPublicEventUsecase(
      page: nextPage,
      categoryId: _categoryId,
      text: _text,
      cityId: _cityId,
      from: _from,
      to: _to,
      longitude: _longitude,
      latitude: _latitude,
    );

    result.fold(
      (failure) => emit(PublicEventsFailure(failure.message)),
      (pageResult) {
        if (pageResult.events.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(PublicEventsSuccess(
            events: [...currentState.events, ...pageResult.events],
            hasReachedMax: pageResult.hasReachedMax,
            currentPage: pageResult.currentPage,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshPublicEvents(
    RefreshPublicEvents event,
    Emitter<PublicEventsState> emit,
  ) async {
    add(FetchPublicEvents(
      page: 1,
      categoryId: _categoryId,
      text: _text,
      cityId: _cityId,
      from: _from,
      to: _to,
      longitude: _longitude,
      latitude: _latitude,
    ));
  }
}
