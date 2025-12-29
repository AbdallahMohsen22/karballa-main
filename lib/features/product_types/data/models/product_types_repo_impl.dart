import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/repositories/product_types_repo.dart';

class ProductTypesRepoImpl implements ProductTypesRepo {
  final ApiClient _productTypesService;

  ProductTypesRepoImpl({required ApiClient productTypesService})
      : _productTypesService = productTypesService;

  @override
  Future<Either<Failure, UnitEntity>> getProductsByType(
      UnitModel unitModel) async {
    return await executeAndHandleError(
      () => _productTypesService.getProductsByType(
        unitModel.page ?? 1,
        unitModel.productTypeId ?? 1,
      ),
    );
  }
}
