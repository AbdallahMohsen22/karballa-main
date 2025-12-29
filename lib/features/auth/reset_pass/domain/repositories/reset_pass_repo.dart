import 'package:dartz/dartz.dart';

import '../../../../../core/resources/api/failure_class.dart';
import '../../data/models/reset_pass_model.dart';
import '../entities/reset_entity.dart';

abstract class ResetPassRepo {
  Future<Either<Failure, ResetPassEntity>> verifyAccount(ResetPassModel resetPassModel);
  Future<Either<Failure, dynamic>> resendCode(ResetPassModel resetPassModel);
}