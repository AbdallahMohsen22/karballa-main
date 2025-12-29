import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/forget_pass_entity.dart';
import '../../domain/repositories/forget_pass_repo.dart';
import '../models/forget_pass_model.dart';

class ForgotPassRepoImpl implements ForgotPassRepo {
  final ApiClient _forgotPassService;

  ForgotPassRepoImpl({required ApiClient forgotPassService}) : _forgotPassService = forgotPassService;

  @override
  Future<Either<Failure, ForgetPassEntity>> userForgotPass(
      ForgetPassModel forgetPassModel) async {
    return executeAndHandleError(
      () => _forgotPassService.forgotPassword(forgetPassModel),
    );
  }
}
