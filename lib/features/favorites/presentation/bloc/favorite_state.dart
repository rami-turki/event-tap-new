import 'package:equatable/equatable.dart';

sealed class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object?> get props => [];
}

final class FavoriteInitial extends FavoriteState {
  const FavoriteInitial();
}

final class FavoriteLoading extends FavoriteState {
  const FavoriteLoading();
}

/// Server returned the updated list of favorited category ids.
final class FavoriteToggleSuccess extends FavoriteState {
  const FavoriteToggleSuccess(this.favoriteCategoryIds);

  final List<int> favoriteCategoryIds;

  @override
  List<Object?> get props => [favoriteCategoryIds];
}

final class FavoriteFailure extends FavoriteState {
  const FavoriteFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
