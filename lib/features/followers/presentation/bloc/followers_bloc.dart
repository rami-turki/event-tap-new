import 'package:event_tap/features/followers/domain/usecase/get_popular_followers.dart';
import 'package:event_tap/features/followers/domain/usecase/refresh_popular_follower_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'followers_event.dart';
import 'followers_state.dart';

class FollowersBloc extends Bloc<FollowersEvent, FollowersState> {
  FollowersBloc({
    required GetPopularFollowersUseCase getPopularFollowersUseCase,
    required RefreshPopularFollowerUseCase refreshPopularFollowerUseCase,
  }) : _getPopularFollowersUseCase = getPopularFollowersUseCase,
       _refreshPopularFollowerUseCase = refreshPopularFollowerUseCase,
       super(const FollowersInitial()) {
    on<FetchPopularFollowers>(_onFetchPopularFollowers);
    on<LoadMorePopularFollowers>(_onLoadMorePopularFollowers);
    on<RefreshPopularFollowers>(_onRefreshPopularFollowers);
  }

  final GetPopularFollowersUseCase _getPopularFollowersUseCase;
  final RefreshPopularFollowerUseCase _refreshPopularFollowerUseCase;
  Future<void> _onFetchPopularFollowers(
    FetchPopularFollowers event,
    Emitter<FollowersState> emit,
  ) async {
    emit(const FollowersLoading());

    final result = await _getPopularFollowersUseCase(page: event.page);

    result.fold((failure) => emit(FollowersFailure(failure.message)), (
      followers,
    ) {
      if (followers.isEmpty) {
        emit(const FollowersEmpty());
      } else {
        emit(
          FollowersSuccess(
            followers: followers,
            hasReachedMax: false,
            currentPage: event.page,
          ),
        );
      }
    });
  }

  Future<void> _onLoadMorePopularFollowers(
    LoadMorePopularFollowers event,
    Emitter<FollowersState> emit,
  ) async {
    final currentState = state;
    if (currentState is! FollowersSuccess || currentState.hasReachedMax) {
      return;
    }

    emit(FollowersLoadingMore(currentState.followers));

    final nextPage = currentState.currentPage + 1;
    final result = await _getPopularFollowersUseCase(page: nextPage);

    result.fold((failure) => emit(FollowersFailure(failure.message)), (
      newFollowers,
    ) {
      if (newFollowers.isEmpty) {
        emit(currentState.copyWith(hasReachedMax: true));
      } else {
        emit(
          FollowersSuccess(
            followers: [...currentState.followers, ...newFollowers],
            hasReachedMax: false,
            currentPage: nextPage,
          ),
        );
      }
    });
  }

  Future<void> _onRefreshPopularFollowers(
    RefreshPopularFollowers event,
    Emitter<FollowersState> emit,
  ) async {
    final result = await _refreshPopularFollowerUseCase(page: 1);
    result.fold((failure) => emit(FollowersFailure(failure.message)), (
      followers,
    ) {
      if (followers.isEmpty) {
        emit(const FollowersEmpty());
      } else {
        emit(
          FollowersSuccess(
            followers: followers,
            hasReachedMax: false,
            currentPage: 1,
          ),
        );
      }
    });
  }
}
