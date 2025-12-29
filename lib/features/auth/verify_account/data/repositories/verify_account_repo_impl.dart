import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/verify_account_entity.dart';
import '../../domain/repositories/verify_account_repo.dart';
import '../models/verify_account_model.dart';





class VerifyAccountRepoImpl implements VerifyAccountRepo {
  final ApiClient _verifyAccountService;
  final ApiClient _resendCodeService;

  VerifyAccountRepoImpl({required ApiClient verifyAccountService, required ApiClient resendCodeService}) : _resendCodeService = resendCodeService, _verifyAccountService = verifyAccountService;

  @override
  Future<Either<Failure, VerifyAccountEntity>> verifyAccount(
      VerifyAccountModel verifyAccountModel) async {
    return executeAndHandleError(() => _verifyAccountService.verifyAccount(verifyAccountModel),);
  }

  @override
  Future<Either<Failure, VerifyAccountEntity>> resendCode(VerifyAccountModel verifyAccountModel) async {
    return executeAndHandleError(() => _resendCodeService.resendCode(verifyAccountModel),);
  }
}
