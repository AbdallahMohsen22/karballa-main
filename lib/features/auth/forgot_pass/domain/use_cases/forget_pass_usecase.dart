import 'package:dartz/dartz.dart';

import '../../../../../core/resources/api/failure_class.dart';
import '../../data/models/forget_pass_model.dart';
import '../entities/forget_pass_entity.dart';
import '../repositories/forget_pass_repo.dart';

class ForgotPassUseCase {
  final ForgotPassRepo _forgotPassRepo;

  ForgotPassUseCase({required ForgotPassRepo forgotPassRepo}) : _forgotPassRepo = forgotPassRepo;

  Future<Either<Failure, ForgetPassEntity>> call(ForgetPassModel forgetPassModel) async {
    return await _forgotPassRepo.userForgotPass(forgetPassModel);
  }
}