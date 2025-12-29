import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/construction_companies_entity.dart';
import '../repositories/home_repo.dart';

class GetConstructionCompaniesUseCase {
  final HomeRepo _homeRepo;

  GetConstructionCompaniesUseCase({required HomeRepo homeRepo}) : _homeRepo = homeRepo;

  Future<Either<Failure, ConstructionCompaniesEntity>> call(num page) async => await _homeRepo.getConstructionCompanies(page);
}