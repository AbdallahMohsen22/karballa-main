import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/verify_account_model.dart';
import '../entities/verify_account_entity.dart';

abstract class VerifyAccountRepo {
  Future<Either<Failure, VerifyAccountEntity>> verifyAccount(VerifyAccountModel verifyAccountModel);
  Future<Either<Failure, VerifyAccountEntity>> resendCode(VerifyAccountModel verifyAccountModel);
}