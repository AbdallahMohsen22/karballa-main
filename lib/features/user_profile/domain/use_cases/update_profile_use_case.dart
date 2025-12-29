import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/profile_model.dart';
import '../entities/profile_entity.dart';
import '../repositories/profile_repo.dart';

class UpdateProfileUseCase {
  final ProfileRepo _profileRepo;

  UpdateProfileUseCase({required ProfileRepo profileRepo}) : _profileRepo = profileRepo;

  Future<Either<Failure, ProfileEntity>> call(ProfileModel profileModel) async => _profileRepo.updateProfile(profileModel);
}