import 'package:equatable/equatable.dart';

sealed class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object?> get props => [];
}

/// Toggles favorite state for the given category ids (API batch).
final class ToggleFavorite extends FavoriteEvent {
  const ToggleFavorite(this.categoryIds);

  final List<int> categoryIds;

  @override
  List<Object?> get props => [categoryIds];
}
