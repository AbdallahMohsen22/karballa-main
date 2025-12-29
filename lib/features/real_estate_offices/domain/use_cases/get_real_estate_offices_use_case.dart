import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/real_estate_offices_entity.dart';
import '../repositories/real_estate_offices_repo.dart';

class GetRealEstateOfficesUseCase {
  final RealEstateOfficesRepo realEstateOfficesRepo;

  GetRealEstateOfficesUseCase({required this.realEstateOfficesRepo});

  Future<Either<Failure, RealEstateOfficesEntity>> call(num page) async => await realEstateOfficesRepo.getRealEstateOffices(page);
}