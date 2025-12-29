import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/change_pass_model.dart';
import '../entities/change_pass_entity.dart';
import '../repositories/change_pass_repo.dart';

class ChangePassUseCase {
  final ChangePassRepo _changePassRepo;

  ChangePassUseCase({required ChangePassRepo changePassRepo}) : _changePassRepo = changePassRepo;

  Future<Either<Failure, ChangePassEntity>> call(ChangePassModel changePassModel) async {
    return await _changePassRepo.changePass(changePassModel);
  }
}