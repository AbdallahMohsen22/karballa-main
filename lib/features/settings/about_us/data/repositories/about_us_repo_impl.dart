import 'package:dartz/dartz.dart';

import 'package:karballa/features/settings/about_us/domain/entities/about_us_entity.dart';

import '../../../../../core/core.dart';
import '../../domain/repositories/about_us_repo.dart';

class AboutUsRepoImpl implements AboutUsRepo {
  final ApiClient _aboutUsService;

  AboutUsRepoImpl({required ApiClient aboutUsService})
      : _aboutUsService = aboutUsService;

  @override
  Future<Either<Failure, AboutUsEntity>> getAboutUsData() async {
    return await executeAndHandleError(
      () => _aboutUsService.getAboutUsData(),
    );
  }
}
