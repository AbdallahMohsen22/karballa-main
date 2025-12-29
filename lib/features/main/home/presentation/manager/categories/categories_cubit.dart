import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/categories_entity.dart';
import '../../../domain/use_cases/get_categories_use_case.dart';

part 'categories_states.dart';

part 'categories_cubit.freezed.dart';

class CategoriesCubit extends Cubit<CategoriesStates> {
  CategoriesCubit({required GetCategoriesUseCase getCategoriesUseCase})
      : _getCategoriesUseCase = getCategoriesUseCase,
        super(const CategoriesStates.initial());

  static CategoriesCubit get(BuildContext context) =>
      BlocProvider.of<CategoriesCubit>(context);

  final GetCategoriesUseCase _getCategoriesUseCase;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  CategoriesEntity? _categoriesEntity;

  /*Future<void> getCategories() async {
    emit(const CategoriesStates.loading());
    final result = await _getCategoriesUseCase();
    result.fold(
      (failure) => emit(CategoriesStates.error(failure)),
      (categories) => emit(CategoriesStates.success(categories)),
    );
  }*/

  Future<void> getCategories() async {
    if (_hasReachedMax) return;

    emit(const CategoriesStates.loading());
    final result = await _getCategoriesUseCase(_currentPage);
    result.fold(
          (failure) => emit(CategoriesStates.error(failure)),
          (newCategoriesEntity) {
        if (newCategoriesEntity.data?.categoryList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _categoriesEntity = newCategoriesEntity;
          _currentPage++;
        }
        emit(CategoriesStates.success(
           _categoriesEntity!,
           _currentPage,
           _hasReachedMax,
        ));
      },
    );
  }

  List<CategoryDetailsEntity> categoriesList =[];
  Future<void> loadMoreCategories() async {
    if (_hasReachedMax) return;

    final result = await _getCategoriesUseCase(_currentPage);
    result.fold(
          (failure) => emit(CategoriesStates.error(failure)),
          (newCategoriesEntity) {
        if (newCategoriesEntity.data?.categoryList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          // Append new categories to the existing list
          final updatedCategoryList = [
            ..._categoriesEntity!.data!.categoryList!,
            ...newCategoriesEntity.data!.categoryList!,
          ];

          _categoriesEntity = CategoriesEntity(
            page: newCategoriesEntity.page,
            success: newCategoriesEntity.success,
            message: newCategoriesEntity.message,
            data: DataEntity(
              categoryList: updatedCategoryList,
            ),
          );

          _currentPage++;
        }
        emit(CategoriesStates.success(
          _categoriesEntity!,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }


}
