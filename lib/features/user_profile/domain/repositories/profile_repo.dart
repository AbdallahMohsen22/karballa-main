import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/profile_model.dart';
import '../entities/profile_entity.dart';

abstract class ProfileRepo {
  Future<Either<Failure, ProfileEntity>> updateProfile(ProfileModel profileModel);
}