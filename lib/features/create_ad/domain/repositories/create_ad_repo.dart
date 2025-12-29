import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/create_ad_model.dart';
import '../entities/create_ad_entity.dart';
import '../entities/ownership_types_entity.dart';

abstract class CreateAdRepo {
  Future<Either<Failure, CreateAdEntity>> createAd(CreateAdModel createAdModel);
  Future<Either<Failure, OwnershipTypesEntity>> getOwnershipTypes();
}