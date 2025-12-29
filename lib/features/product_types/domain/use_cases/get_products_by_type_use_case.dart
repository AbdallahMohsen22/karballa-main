import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../repositories/product_types_repo.dart';

class GetProductsByTypeUseCase {
  final ProductTypesRepo _productTypesRepo;

  GetProductsByTypeUseCase({required ProductTypesRepo productTypesRepo}) : _productTypesRepo = productTypesRepo;

  Future<Either<Failure, UnitEntity>> call(UnitModel unitModel) async => _productTypesRepo.getProductsByType(unitModel);
}