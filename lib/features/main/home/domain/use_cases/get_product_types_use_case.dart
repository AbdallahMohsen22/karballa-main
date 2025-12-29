import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/product_types_entity.dart';
import '../repositories/home_repo.dart';

class GetProductTypesUseCase {
  final HomeRepo _homeRepo;

  GetProductTypesUseCase({required HomeRepo homeRepo}) : _homeRepo = homeRepo;

  Future<Either<Failure, ProductTypesEntity>> call() async => await _homeRepo.getProductTypes();

}