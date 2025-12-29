import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/residential_complexes_entity.dart';

abstract class ResidentialComplexesRepo {
  Future<Either<Failure, ResidentialComplexesEntity>> getResidentialComplexes(num page);
}