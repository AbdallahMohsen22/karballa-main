import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../data/models/delete_account_model.dart';
import '../../../domain/entities/delete_account_entity.dart';
import '../../../domain/use_cases/delete_account_use_case.dart';

part 'delete_account_states.dart';

part 'delete_account_cubit.freezed.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountStates> {
  DeleteAccountCubit({required DeleteAccountUseCase deleteAccountUseCase})
      : _deleteAccountUseCase = deleteAccountUseCase,
        super(const DeleteAccountStates.initial());

  static DeleteAccountCubit get(BuildContext context) =>
      BlocProvider.of<DeleteAccountCubit>(context);

  final DeleteAccountUseCase _deleteAccountUseCase;

  Future<void> deleteAccount(DeleteAccountModel deleteAccountModel) async {
    emit(const DeleteAccountStates.loading());

    final result = await _deleteAccountUseCase(deleteAccountModel);

    result.fold(
      (failure) => emit(DeleteAccountStates.error(failure)),
      (deleteAccountEntity) =>
          emit(DeleteAccountStates.success(deleteAccountEntity)),
    );
  }
}
