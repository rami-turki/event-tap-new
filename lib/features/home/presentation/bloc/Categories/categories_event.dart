import 'package:equatable/equatable.dart';

sealed class CategoriesEvent extends Equatable {
  const CategoriesEvent();

  @override
  List<Object?> get props => [];
}

final class FetchCategories extends CategoriesEvent {
  const FetchCategories();
}

final class RefreshCategories extends CategoriesEvent {
  const RefreshCategories();
}

final class ToggleCategoryFavorite extends CategoriesEvent {
  const ToggleCategoryFavorite(this.categoryId);

  final int categoryId;

  @override
  List<Object?> get props => [categoryId];
}
