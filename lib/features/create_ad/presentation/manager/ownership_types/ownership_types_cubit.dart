import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/core.dart';
import '../../../domain/entities/ownership_types_entity.dart';
import '../../../domain/use_cases/get_ownership_types_use_case.dart';

part 'ownership_types_states.dart';

part 'ownership_types_cubit.freezed.dart';

class OwnershipTypesCubit extends Cubit<OwnershipTypesStates> {
  OwnershipTypesCubit(
      {required GetOwnershipTypesUseCase getOwnershipTypesUseCase})
      : _getOwnershipTypesUseCase = getOwnershipTypesUseCase,
        super(const OwnershipTypesStates.initial());

  static OwnershipTypesCubit get(BuildContext context) =>
      BlocProvider.of<OwnershipTypesCubit>(context);

  final GetOwnershipTypesUseCase _getOwnershipTypesUseCase;

  Future<void> getOwnershipTypes() async {
    emit(const OwnershipTypesStates.loading());

    final result = await _getOwnershipTypesUseCase();

    result.fold(
      (l) => emit(OwnershipTypesStates.error(l)),
      (r) => emit(OwnershipTypesStates.success(r)),
    );
  }
}
