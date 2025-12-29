import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/engineering_offices_entity.dart';
import '../repositories/home_repo.dart';

class GetEngineeringOfficesUseCase {
  final HomeRepo _homeRepo;

  GetEngineeringOfficesUseCase({required HomeRepo homeRepo}) : _homeRepo = homeRepo;

  Future<Either<Failure, EngineeringOfficesEntity>> call(num page) async => await _homeRepo.getEngineeringOffices(page);
}