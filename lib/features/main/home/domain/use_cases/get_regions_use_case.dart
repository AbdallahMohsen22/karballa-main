import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/regions_entity.dart';
import '../repositories/home_repo.dart';

class GetRegionsUseCase {
  final HomeRepo _homeRepo;

  GetRegionsUseCase({required HomeRepo homeRepo}) : _homeRepo = homeRepo;

  Future<Either<Failure, RegionsEntity>> call() async => await _homeRepo.getRegions();

}