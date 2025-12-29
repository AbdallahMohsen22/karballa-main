import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/delete_account_model.dart';
import '../entities/delete_account_entity.dart';

abstract class DeleteAccountRepo {
  Future<Either<Failure, DeleteAccountEntity>> deleteAccount(DeleteAccountModel deleteAccountModel);
}