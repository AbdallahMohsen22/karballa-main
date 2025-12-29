import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:karballa/features/settings/about_us/domain/use_cases/get_about_us_data_use_case.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/about_us_entity.dart';

part 'about_us_states.dart';

part 'about_us_cubit.freezed.dart';

class AboutUsCubit extends Cubit<AboutUsStates> {
  AboutUsCubit({required GetAboutUsDataUseCase getAboutUsDataUseCase})
      : _getAboutUsDataUseCase = getAboutUsDataUseCase,
        super(const AboutUsStates.initial());

  static AboutUsCubit get(BuildContext context) =>
      BlocProvider.of<AboutUsCubit>(context);

  final GetAboutUsDataUseCase _getAboutUsDataUseCase;

  Future<void> getAboutUsData() async {
    emit(const AboutUsStates.initial());

    final result = await _getAboutUsDataUseCase();

    result.fold(
      (l) => emit(AboutUsStates.error(l)),
      (r) => emit(AboutUsStates.success(r)),
    );
  }
}
