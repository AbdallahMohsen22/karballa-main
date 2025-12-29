import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/social_media_links_entity.dart';
import '../../domain/use_cases/get_social_media_links_use_case.dart';

part 'social_media_states.dart';

part 'social_media_cubit.freezed.dart';

class SocialMediaCubit extends Cubit<SocialMediaStates> {
  SocialMediaCubit({required GetSocialMediaLinksUseCase getSocialMediaLinksUseCase }) : _getSocialMediaLinksUseCase = getSocialMediaLinksUseCase, super(const SocialMediaStates.initial());

  static SocialMediaCubit get(BuildContext context) =>
      BlocProvider.of<SocialMediaCubit>(context);

  final GetSocialMediaLinksUseCase _getSocialMediaLinksUseCase;

  Future<void> getSocialMediaLinks() async {
    emit(const SocialMediaStates.loading());

    final result = await _getSocialMediaLinksUseCase();

    result.fold(
      (l) => emit(SocialMediaStates.error(l)),
      (r) => emit(SocialMediaStates.success(r)),
    );
  }
}
