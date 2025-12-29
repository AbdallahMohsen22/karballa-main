import 'package:dartz/dartz.dart';

import '../../../../../core/resources/api/failure_class.dart';
import '../../data/models/reset_pass_model.dart';
import '../repositories/reset_pass_repo.dart';

class ResendCodeUseCase {
  final ResetPassRepo _resetPassRepo;

  ResendCodeUseCase({required ResetPassRepo resetPassRepo}) : _resetPassRepo = resetPassRepo;

  Future<Either<Failure, dynamic>> call(ResetPassModel resetPassModel) async {
    return await _resetPassRepo.resendCode(resetPassModel);
  }
}