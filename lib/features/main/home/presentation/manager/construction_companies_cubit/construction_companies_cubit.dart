import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/construction_companies_entity.dart';
import '../../../domain/use_cases/get_construction_companies_use_case.dart';

part 'construction_companies_states.dart';

part 'construction_companies_cubit.freezed.dart';

class ConstructionCompaniesCubit extends Cubit<ConstructionCompaniesStates> {
  ConstructionCompaniesCubit(
      {required GetConstructionCompaniesUseCase
          getConstructionCompaniesUseCase})
      : _getConstructionCompaniesUseCase = getConstructionCompaniesUseCase,
        super(const ConstructionCompaniesStates.initial());

  static ConstructionCompaniesCubit get(BuildContext context) =>
      BlocProvider.of<ConstructionCompaniesCubit>(context);

  final GetConstructionCompaniesUseCase _getConstructionCompaniesUseCase;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  ConstructionCompaniesEntity? _constructionCompaniesEntity;

  Future<void> getConstructionCompanies() async {
    if (_hasReachedMax) return;

    emit(const ConstructionCompaniesStates.loading());
    final result = await _getConstructionCompaniesUseCase(_currentPage);
    result.fold(
          (failure) => emit(ConstructionCompaniesStates.error(failure)),
          (newCompaniesEntity) {
        if (newCompaniesEntity.data?.companyList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _constructionCompaniesEntity = newCompaniesEntity;
          _currentPage++;
        }
        emit(ConstructionCompaniesStates.success(
          newCompaniesEntity,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }

  Future<void> loadMoreCategories() async {
    if (_hasReachedMax) return;

    final result = await _getConstructionCompaniesUseCase(_currentPage);
    result.fold(
          (failure) => emit(ConstructionCompaniesStates.error(failure)),
          (newCompaniesEntity) {
        if (newCompaniesEntity.data?.companyList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          // Append new categories to the existing list
          final updatedCompanyList = [
            ..._constructionCompaniesEntity!.data!.companyList!,
            ...newCompaniesEntity.data!.companyList!,
          ];

          _constructionCompaniesEntity = ConstructionCompaniesEntity(
            page: newCompaniesEntity.page,
            success: newCompaniesEntity.success,
            message: newCompaniesEntity.message,
            data: CompanyDataEntity(
              companyList: updatedCompanyList,
            ),
          );

          _currentPage++;
        }
        emit(ConstructionCompaniesStates.success(
          _constructionCompaniesEntity!,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }
}
