
// ignore_for_file: one_member_abstracts

import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/fcm_model.dart';
import '../../data/models/login_model.dart';
import '../entities/fcm_entity.dart';
import '../entities/login_entity.dart';


abstract class LoginRepo {
  Future<Either<Failure, LoginEntity>> userLogin(LoginModel loginModel);
  Future<Either<Failure, FcmEntity>> updateFcmDeviceToken(FcmModel fcmModel);
}
