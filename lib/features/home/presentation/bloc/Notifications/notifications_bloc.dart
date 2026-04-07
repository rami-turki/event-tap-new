import 'package:event_tap/features/home/domain/usecases/get_notifications_use_case.dart';
import 'package:event_tap/features/home/domain/usecases/refresh_notifications_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'notifications_event.dart';
import 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc({
    required GetNotificationsUseCase getNotificationsUseCase,
    required RefreshNotificationsUseCase refreshNotificationsUseCase,
  }) : _getNotificationsUseCase = getNotificationsUseCase,
       _refreshNotificationsUseCase = refreshNotificationsUseCase,
       super(const NotificationsInitial()) {
    on<FetchNotifications>(_onFetchNotifications);
    on<RefreshNotifications>(_onRefreshNotifications);
  }

  final GetNotificationsUseCase _getNotificationsUseCase;
  final RefreshNotificationsUseCase _refreshNotificationsUseCase;
  Future<void> _onFetchNotifications(
    FetchNotifications event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(const NotificationsLoading());

    final result = await _getNotificationsUseCase();
    result.fold((failure) => emit(NotificationsFailure(failure.message)), (
      notifications,
    ) {
      if (notifications.isEmpty) {
        emit(const NotificationsEmpty());
      } else {
        emit(NotificationsSuccess(notifications));
      }
    });
  }

  Future<void> _onRefreshNotifications(
    RefreshNotifications event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(const NotificationsLoading());
    final result = await _refreshNotificationsUseCase();
    result.fold((failure) => emit(NotificationsFailure(failure.message)), (
      notifications,
    ) {
      if (notifications.isEmpty) {
        emit(const NotificationsEmpty());
      } else {
        emit(NotificationsSuccess(notifications));
      }
    });
  }
}
