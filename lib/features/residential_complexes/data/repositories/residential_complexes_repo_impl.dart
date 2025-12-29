import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/entities/residential_complexes_entity.dart';
import '../../domain/repositories/residential_complexes_repo.dart';

class ResidentialComplexesRepoImpl implements ResidentialComplexesRepo {
  final ApiClient residentialComplexesService;

  ResidentialComplexesRepoImpl({required this.residentialComplexesService});
  @override
  Future<Either<Failure, ResidentialComplexesEntity>> getResidentialComplexes(num page) async {
    return await executeAndHandleError(
          () => residentialComplexesService.getResidentialComplexes(page),
    );
  }
}