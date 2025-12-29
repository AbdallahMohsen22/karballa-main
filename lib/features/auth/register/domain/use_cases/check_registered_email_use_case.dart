import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/check_registered_email_model.dart';
import '../entities/check_registered_email_entity.dart';
import '../repositories/register_repo.dart';

class CheckRegisteredEmailUseCase {
  final RegisterRepo _registerRepo;

  CheckRegisteredEmailUseCase({required RegisterRepo registerRepo}) : _registerRepo = registerRepo;

  Future<Either<Failure, CheckRegisteredEmailEntity>> call(CheckRegisteredEmailModel checkRegisteredEmailModel) async {
    return await _registerRepo.checkRegisteredEmail(checkRegisteredEmailModel);
  }
}
