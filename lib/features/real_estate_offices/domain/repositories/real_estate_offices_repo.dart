import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/real_estate_offices_entity.dart';

abstract class RealEstateOfficesRepo {
  Future<Either<Failure, RealEstateOfficesEntity>> getRealEstateOffices(num page);
  Future<Either<Failure, UnitEntity>> getOfficeUnits(num officeId, num page);
}