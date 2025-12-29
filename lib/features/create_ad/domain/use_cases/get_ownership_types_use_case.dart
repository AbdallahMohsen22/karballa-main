import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/ownership_types_entity.dart';
import '../repositories/create_ad_repo.dart';

class GetOwnershipTypesUseCase {
  final CreateAdRepo _createAdRepo;

  GetOwnershipTypesUseCase({required CreateAdRepo createAdRepo}) : _createAdRepo = createAdRepo;

  Future<Either<Failure, OwnershipTypesEntity>> call() async => await _createAdRepo.getOwnershipTypes();
}