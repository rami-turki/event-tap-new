import 'package:event_tap/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:event_tap/features/home/domain/usecases/refresh_categories_use_case.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'categories_event.dart';
import 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc({
    required GetCategoriesUsecase getCategoriesUsecase,
    required RefreshCategoriesUseCase refreshCategoriesUseCase,
  }) : _getCategoriesUsecase = getCategoriesUsecase,
       _refreshCategoriesUseCase = refreshCategoriesUseCase,
       super(const CategoriesInitial()) {
    on<FetchCategories>(_onFetchCategories);
    on<RefreshCategories>(_onRefreshCategories);
  }

  final GetCategoriesUsecase _getCategoriesUsecase;
  final RefreshCategoriesUseCase _refreshCategoriesUseCase;
  Future<void> _onFetchCategories(
    FetchCategories event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(const CategoriesLoading());

    final result = await _getCategoriesUsecase();
    result.fold((failure) => emit(CategoriesFailure(failure.message)), (
      categories,
    ) {
      if (categories.isEmpty) {
        emit(const CategoriesEmpty());
      } else {
        emit(CategoriesSuccess(categories));
      }
    });
  }

  Future<void> _onRefreshCategories(
    RefreshCategories event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(const CategoriesLoading());
    final result = await _refreshCategoriesUseCase();
    result.fold((failure) => emit(CategoriesFailure(failure.message)), (
      categories,
    ) {
      if (categories.isEmpty) {
        emit(const CategoriesEmpty());
      } else {
        emit(CategoriesSuccess(categories));
      }
    });
  }
}
