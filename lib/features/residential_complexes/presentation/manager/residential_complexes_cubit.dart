import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:karballa/core/core.dart';
import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';
import 'package:karballa/features/residential_complexes/domain/use_cases/get_residential_complexes_use_case.dart';

part 'residential_complexes_state.dart';
part 'residential_complexes_cubit.freezed.dart';

class ResidentialComplexesCubit extends Cubit<ResidentialComplexesState> {
  ResidentialComplexesCubit({required this.getResidentialComplexesUseCase}) : super(const ResidentialComplexesState.initial());



  static ResidentialComplexesCubit get(BuildContext context) =>
      BlocProvider.of<ResidentialComplexesCubit>(context);

  final GetResidentialComplexesUseCase getResidentialComplexesUseCase;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  ResidentialComplexesEntity? _realEstatesOfficesEntity;

  Future<void> getResidentialComplexesOffices() async {
    if (_hasReachedMax) return;

    emit(const ResidentialComplexesState.loading());

    final result = await getResidentialComplexesUseCase(_currentPage);

    result.fold(
          (failure) => emit(ResidentialComplexesState.error(failure)),
          (newOfficesEntity) {
        if (newOfficesEntity.data?.officesList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _realEstatesOfficesEntity = newOfficesEntity;
          _currentPage++;
        }
        emit(ResidentialComplexesState.success(
          newOfficesEntity,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }

  Future<void> loadMoreCategories() async {
    if (_hasReachedMax) return;

    final result = await getResidentialComplexesUseCase(_currentPage);

    result.fold(
          (failure) => emit(ResidentialComplexesState.error(failure)),
          (newOfficesEntity) {
        if (newOfficesEntity.data?.officesList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          // Append new categories to the existing list
          final updatedOfficeList = [
            ..._realEstatesOfficesEntity!.data!.officesList!,
            ...newOfficesEntity.data!.officesList!,
          ];

          _realEstatesOfficesEntity = ResidentialComplexesEntity(
            page: newOfficesEntity.page,
            success: newOfficesEntity.success,
            message: newOfficesEntity.message,
            data: ResidentialComplexesDataEntity(
              officesList: updatedOfficeList,
            ),
          );

          _currentPage++;
        }
        emit(ResidentialComplexesState.success(
          _realEstatesOfficesEntity!,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }


}
