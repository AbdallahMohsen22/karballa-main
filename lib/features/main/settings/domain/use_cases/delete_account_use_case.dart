import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/delete_account_model.dart';
import '../entities/delete_account_entity.dart';
import '../repositories/delete_account_repo.dart';

class DeleteAccountUseCase {
  final DeleteAccountRepo _deleteAccountRepo;

  DeleteAccountUseCase({required DeleteAccountRepo deleteAccountRepo}) : _deleteAccountRepo = deleteAccountRepo;

  Future<Either<Failure, DeleteAccountEntity>> call(DeleteAccountModel deleteAccountModel) async => await _deleteAccountRepo.deleteAccount(deleteAccountModel);

}