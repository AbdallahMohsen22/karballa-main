import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/login_model.dart';
import '../entities/login_entity.dart';
import '../repositories/login_repo.dart';

class LoginUseCase {
  final LoginRepo _loginRepo;

  LoginUseCase({
    required LoginRepo loginRepo,
  }) : _loginRepo = loginRepo;

  Future<Either<Failure, LoginEntity>> call(LoginModel loginModel) async {
    return await _loginRepo.userLogin(loginModel);
  }
}
