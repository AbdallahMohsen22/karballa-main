import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/core.dart';
import '../../data/models/profile_model.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/use_cases/update_profile_use_case.dart';

part 'profile_states.dart';
part 'profile_cubit.freezed.dart';

class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit({required UpdateProfileUseCase updateProfileUseCase}) : _updateProfileUseCase = updateProfileUseCase, super(const ProfileStates.initial());

  static ProfileCubit get(BuildContext context) => BlocProvider.of<ProfileCubit>(context);

  final UpdateProfileUseCase _updateProfileUseCase;

  Future<void> updateProfile(ProfileModel profileModel) async {
    emit(const ProfileStates.loading());

    final result = await _updateProfileUseCase(profileModel);

    result.fold(
      (failure) => emit(ProfileStates.error(failure)),
      (profileEntity) => emit(ProfileStates.success(profileEntity)),
    );
  }

  XFile? image;


}
