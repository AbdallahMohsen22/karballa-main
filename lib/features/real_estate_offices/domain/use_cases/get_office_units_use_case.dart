import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../repositories/real_estate_offices_repo.dart';

class GetOfficeUnitsUseCase {
  final RealEstateOfficesRepo _realEstateOfficeRepo;
  GetOfficeUnitsUseCase({required RealEstateOfficesRepo realEstateOfficeRepo}) : _realEstateOfficeRepo = realEstateOfficeRepo;

  Future<Either<Failure, UnitEntity>> call(num officeId, num page) async => await _realEstateOfficeRepo.getOfficeUnits(officeId, page);
}