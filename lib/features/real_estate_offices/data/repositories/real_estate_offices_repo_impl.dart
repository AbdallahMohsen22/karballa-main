import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/entities/real_estate_offices_entity.dart';
import '../../domain/repositories/real_estate_offices_repo.dart';

class RealEstateOfficesRepoImpl implements RealEstateOfficesRepo {
  final ApiClient realEstateOfficesService;

  RealEstateOfficesRepoImpl({required this.realEstateOfficesService});
  @override
  Future<Either<Failure, RealEstateOfficesEntity>> getRealEstateOffices(num page) async {
    return await executeAndHandleError(
          () => realEstateOfficesService.getRealEstateOffices(page),
    );
  }

  @override
  Future<Either<Failure, UnitEntity>> getOfficeUnits(num officeId, num page) async {
    return await executeAndHandleError(
          () => realEstateOfficesService.getProductsByOfficeId(page, officeId),
    );
  }

}