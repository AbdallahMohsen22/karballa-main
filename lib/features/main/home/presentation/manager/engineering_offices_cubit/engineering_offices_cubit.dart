import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/engineering_offices_entity.dart';
import '../../../domain/use_cases/get_engineering_offices_use_case.dart';

part 'engineering_offices_states.dart';

part 'engineering_offices_cubit.freezed.dart';

class EngineeringOfficesCubit extends Cubit<EngineeringOfficesStates> {
  EngineeringOfficesCubit({required  GetEngineeringOfficesUseCase getEngineeringOfficesUseCase}) :_getEngineeringOfficesUseCase = getEngineeringOfficesUseCase, super(const EngineeringOfficesStates.initial());

  static EngineeringOfficesCubit get(BuildContext context) =>
      BlocProvider.of<EngineeringOfficesCubit>(context);

  final GetEngineeringOfficesUseCase _getEngineeringOfficesUseCase;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  EngineeringOfficesEntity? _realEstatesOfficesEntity;

  Future<void> getEngineeringOffices() async {
    if (_hasReachedMax) return;

    emit(const EngineeringOfficesStates.loading());

    final result = await _getEngineeringOfficesUseCase(_currentPage);

    result.fold(
          (failure) => emit(EngineeringOfficesStates.error(failure)),
          (newOfficesEntity) {
        if (newOfficesEntity.data?.officeList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _realEstatesOfficesEntity = newOfficesEntity;
          _currentPage++;
        }
        emit(EngineeringOfficesStates.success(
          newOfficesEntity,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }

  Future<void> loadMoreCategories() async {
    if (_hasReachedMax) return;

    final result = await _getEngineeringOfficesUseCase(_currentPage);

    result.fold(
          (failure) => emit(EngineeringOfficesStates.error(failure)),
          (newOfficesEntity) {
        if (newOfficesEntity.data?.officeList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          // Append new categories to the existing list
          final updatedOfficeList = [
            ..._realEstatesOfficesEntity!.data!.officeList!,
            ...newOfficesEntity.data!.officeList!,
          ];

          _realEstatesOfficesEntity = EngineeringOfficesEntity(
            page: newOfficesEntity.page,
            success: newOfficesEntity.success,
            message: newOfficesEntity.message,
            data: EngineeringOfficesDataEntity(
              officeList: updatedOfficeList,
            ),
          );

          _currentPage++;
        }
        emit(EngineeringOfficesStates.success(
          _realEstatesOfficesEntity!,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }
}
