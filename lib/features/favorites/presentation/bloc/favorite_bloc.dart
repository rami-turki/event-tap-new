import 'package:event_tap/features/favorites/domain/use case/toggle_favorite.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'favorite_event.dart';
import 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc({required ToggleFavoriteUseCase toggleFavoriteUseCase})
    : _toggleFavoriteUseCase = toggleFavoriteUseCase,
      super(const FavoriteInitial()) {
    on<ToggleFavorite>(_onToggleFavorite);
  }

  final ToggleFavoriteUseCase _toggleFavoriteUseCase;

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(const FavoriteLoading());
    final result = await _toggleFavoriteUseCase(event.categoryIds);
    result.fold(
      (failure) => emit(FavoriteFailure(failure.message)),
      (ids) => emit(FavoriteToggleSuccess(ids)),
    );
  }
}
