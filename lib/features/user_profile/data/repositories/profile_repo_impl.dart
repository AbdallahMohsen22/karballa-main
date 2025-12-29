import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/core.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repo.dart';
import '../models/profile_model.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ApiClient _profileService;

  ProfileRepoImpl({required ApiClient profileService})
      : _profileService = profileService;

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile(
      ProfileModel profileModel) async {
    final FormData formData = FormData();

    if (profileModel.firstName != null) {
      formData.fields.add(MapEntry('first_name', profileModel.firstName!));
    }
    if (profileModel.lastName != null) {
      formData.fields.add(MapEntry('last_name', profileModel.lastName!));
    }
    if (profileModel.phone != null) {
      formData.fields.add(MapEntry('phone', profileModel.phone!));
    }
    if (profileModel.method != null) {
      formData.fields.add(MapEntry('_method', profileModel.method!));
    }

    // Handle profileImage as a file
    if (profileModel.profileImage != null) {
      final file = File(profileModel.profileImage!);
      final fileName = profileModel.profileImage!.split("/").last;
      formData.files.add(MapEntry(
        'avatar',
        await MultipartFile.fromFile(file.path, filename: fileName),
      ));
    }

    return await executeAndHandleError(
      () => _profileService.updateProfile(
        AppVars.bearerToken,
        formData,
      ),
    );
  }
}
