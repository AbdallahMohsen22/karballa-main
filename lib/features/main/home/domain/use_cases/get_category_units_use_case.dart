import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../repositories/home_repo.dart';

class GetCategoryUnitsUseCase {
  final HomeRepo _homeRepo;

  GetCategoryUnitsUseCase({required HomeRepo homeRepo}) : _homeRepo = homeRepo;

  Future<Either<Failure, UnitEntity>> call(UnitModel unitModel) async => await _homeRepo.getCategoryUnits(unitModel);
}