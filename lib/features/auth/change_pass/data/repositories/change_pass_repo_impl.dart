import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/change_pass_entity.dart';
import '../../domain/repositories/change_pass_repo.dart';
import '../models/change_pass_model.dart';

class ChangePassRepoImpl implements ChangePassRepo {
  final ApiClient _changePassService;

  ChangePassRepoImpl({required ApiClient changePassService}) : _changePassService = changePassService;

  @override
  Future<Either<Failure, ChangePassEntity>> changePass(
      ChangePassModel changePassModel) async {
    return executeAndHandleError(
      () => _changePassService.changePass(changePassModel),
    );
  }
}
