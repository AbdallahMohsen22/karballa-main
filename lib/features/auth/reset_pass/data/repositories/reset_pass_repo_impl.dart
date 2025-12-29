import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';

import '../../domain/entities/reset_entity.dart';
import '../../domain/repositories/reset_pass_repo.dart';
import '../models/reset_pass_model.dart';


class ResetPassRepoImpl implements ResetPassRepo {
  final ApiClient _resetPassService;
  final ApiClient _resendCodeService;

  ResetPassRepoImpl({
    required ApiClient resetPassService,
    required ApiClient resendCodeService,
  }) : _resendCodeService = resendCodeService, _resetPassService = resetPassService;

  @override
  Future<Either<Failure, ResetPassEntity>> verifyAccount(
      ResetPassModel resetPassModel) async {
    return executeAndHandleError(() => _resetPassService.resetPassword(resetPassModel),);
  }

  @override
  Future<Either<Failure, dynamic>> resendCode(ResetPassModel resetPassModel) async {
    return executeAndHandleError(() => _resendCodeService.resendResetOtp(resetPassModel),);
  }
}
