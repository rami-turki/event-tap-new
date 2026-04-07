import 'package:equatable/equatable.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';

sealed class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object?> get props => [];
}

final class CategoriesInitial extends CategoriesState {
  const CategoriesInitial();
}

final class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

final class CategoriesSuccess extends CategoriesState {
  const CategoriesSuccess(this.categories);

  final List<CategoriesModel> categories;

  @override
  List<Object?> get props => [categories];
}

final class CategoriesFailure extends CategoriesState {
  const CategoriesFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class CategoriesEmpty extends CategoriesState {
  const CategoriesEmpty();
}
