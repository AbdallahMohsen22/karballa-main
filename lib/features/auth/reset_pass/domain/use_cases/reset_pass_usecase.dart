import 'package:dartz/dartz.dart';

import '../../../../../core/resources/api/failure_class.dart';
import '../../data/models/reset_pass_model.dart';
import '../entities/reset_entity.dart';
import '../repositories/reset_pass_repo.dart';

class ResetPassUseCase {
  final ResetPassRepo _resetPassRepo;

  ResetPassUseCase({required ResetPassRepo resetPassRepo}) : _resetPassRepo = resetPassRepo;

  Future<Either<Failure, ResetPassEntity>> call(ResetPassModel resetPassModel) async {
    return await _resetPassRepo.verifyAccount(resetPassModel);
  }
}