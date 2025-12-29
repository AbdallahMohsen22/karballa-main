import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/Product_details_entity.dart';
import '../repositories/product_details_repo.dart';

class GetProductDetailsUseCase {
  final ProductDetailsRepo _productDetailsRepo;

  GetProductDetailsUseCase({required ProductDetailsRepo productDetailsRepo}) : _productDetailsRepo = productDetailsRepo;

  Future<Either<Failure, ProductDetailsEntity>> getProductDetails(num id) async => await _productDetailsRepo.getProductDetails(id);
}