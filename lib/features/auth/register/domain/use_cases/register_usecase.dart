import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/register_model.dart';
import '../entities/register_entity.dart';
import '../repositories/register_repo.dart';

class RegisterUseCase {
  final RegisterRepo _registerRepo;

  RegisterUseCase({required RegisterRepo registerRepo}) : _registerRepo = registerRepo;

  Future<Either<Failure, RegisterEntity>> call(RegisterModel registerModel) async {
    return await _registerRepo.userRegister(registerModel);
  }
}
