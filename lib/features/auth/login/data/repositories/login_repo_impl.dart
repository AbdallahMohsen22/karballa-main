import 'package:dartz/dartz.dart';
import 'package:karballa/features/auth/login/data/models/fcm_model.dart';
import 'package:karballa/features/auth/login/domain/entities/fcm_entity.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/login_repo.dart';
import '../models/login_model.dart';

class LoginRepoImpl implements LoginRepo {
  final ApiClient _loginService;

  LoginRepoImpl({required ApiClient loginService})
      : _loginService = loginService;

  @override
  Future<Either<Failure, LoginEntity>> userLogin(LoginModel loginModel) async {
    return executeAndHandleError(
      () => _loginService.login(loginModel),
    );
  }

  @override
  Future<Either<Failure, FcmEntity>> updateFcmDeviceToken(
      FcmModel fcmModel) async {
    return await executeAndHandleError(
      () => _loginService.updateFcmDeviceToken(
        AppVars.bearerToken,
        fcmModel,
      ),
    );
  }
}
