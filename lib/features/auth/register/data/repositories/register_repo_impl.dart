import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/check_registered_email_entity.dart';
import '../../domain/entities/register_entity.dart';
import '../../domain/repositories/register_repo.dart';
import '../models/check_registered_email_model.dart';
import '../models/register_model.dart';

class RegisterRepoImpl implements RegisterRepo {
  final ApiClient _registerService;

  RegisterRepoImpl({required ApiClient registerService}) : _registerService = registerService;

  @override
  Future<Either<Failure, RegisterEntity>> userRegister(
      RegisterModel registerModel) async {
    return executeAndHandleError(
      () => _registerService.register(registerModel),
    );
  }

  @override
  Future<Either<Failure, CheckRegisteredEmailEntity>> checkRegisteredEmail(CheckRegisteredEmailModel checkRegisteredEmailModel) async {
    return executeAndHandleError(
    () => _registerService.checkRegisteredEmail(checkRegisteredEmailModel),
    );
  }
}
