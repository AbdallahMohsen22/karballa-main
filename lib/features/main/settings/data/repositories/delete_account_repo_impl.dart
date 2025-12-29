import 'package:dartz/dartz.dart';




import '../../../../../core/core.dart';
import '../../domain/entities/delete_account_entity.dart';
import '../../domain/repositories/delete_account_repo.dart';
import '../models/delete_account_model.dart';

class DeleteAccountRepoImpl implements DeleteAccountRepo {
  final ApiClient _deleteAccountService;

  DeleteAccountRepoImpl({required ApiClient deleteAccountService})
      : _deleteAccountService = deleteAccountService;

  @override
  Future<Either<Failure, DeleteAccountEntity>> deleteAccount(
      DeleteAccountModel deleteAccountModel) async {
    return await executeAndHandleError(
      () => _deleteAccountService.deleteAccount(
          AppVars.bearerToken,
          deleteAccountModel,),
    );
  }
}
