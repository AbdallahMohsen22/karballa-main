import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/residential_complexes_entity.dart';
import '../repositories/residential_complexes_repo.dart';

class GetResidentialComplexesUseCase {
  final ResidentialComplexesRepo residentialComplexesRepo;

  GetResidentialComplexesUseCase({required this.residentialComplexesRepo});

  Future<Either<Failure, ResidentialComplexesEntity>> call(num page) async => await residentialComplexesRepo.getResidentialComplexes(page);
}