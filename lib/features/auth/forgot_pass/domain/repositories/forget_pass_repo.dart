// ignore_for_file: one_member_abstracts

import 'package:dartz/dartz.dart';

import '../../../../../core/resources/api/failure_class.dart';
import '../../data/models/forget_pass_model.dart';
import '../entities/forget_pass_entity.dart';

abstract class ForgotPassRepo {
  Future<Either<Failure, ForgetPassEntity>> userForgotPass(ForgetPassModel forgetPassModel);
}
