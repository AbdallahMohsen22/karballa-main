import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/check_registered_email_model.dart';
import '../../data/models/register_model.dart';
import '../entities/check_registered_email_entity.dart';
import '../entities/register_entity.dart';

abstract class RegisterRepo {
  Future<Either<Failure, RegisterEntity>> userRegister(RegisterModel registerModel);
  Future<Either<Failure, CheckRegisteredEmailEntity>> checkRegisteredEmail(CheckRegisteredEmailModel checkRegisteredEmailModel);
}