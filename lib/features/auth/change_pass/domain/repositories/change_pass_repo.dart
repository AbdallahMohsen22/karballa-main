// ignore_for_file: one_member_abstracts

import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/change_pass_model.dart';
import '../entities/change_pass_entity.dart';

abstract class ChangePassRepo {
  Future<Either<Failure, ChangePassEntity>> changePass(ChangePassModel changePassModel);
}
