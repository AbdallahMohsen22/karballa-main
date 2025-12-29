import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/about_us_entity.dart';
import '../repositories/about_us_repo.dart';

class GetAboutUsDataUseCase {
  final AboutUsRepo _aboutUsRepo;

  GetAboutUsDataUseCase({required AboutUsRepo aboutUsRepo}) : _aboutUsRepo = aboutUsRepo;

  Future<Either<Failure, AboutUsEntity>> call() async => await _aboutUsRepo.getAboutUsData();
}