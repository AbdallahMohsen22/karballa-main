import 'package:dartz/dartz.dart';


import 'package:karballa/features/unit_details/domain/entities/Product_details_entity.dart';

import '../../../../core/core.dart';
import '../../domain/repositories/product_details_repo.dart';

class ProductDetailsRepoImpl implements ProductDetailsRepo {
  final ApiClient _productDetailsService;

  ProductDetailsRepoImpl({required ApiClient productDetailsService}) : _productDetailsService = productDetailsService;

  @override
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails(num id) async {
    return await executeAndHandleError(() => _productDetailsService.getProductDetails(AppVars.bearerToken, id),);
  }

  @override
  Future<Either<Failure, ProductDetailsEntity>> increaseShareNumber(num id) async {
    return await executeAndHandleError(() => _productDetailsService.increaseShareNumber(id),);

  }

}