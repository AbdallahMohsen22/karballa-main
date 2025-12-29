import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/Product_details_entity.dart';
import '../repositories/product_details_repo.dart';

class IncreaseShareNumberUseCase {
  final ProductDetailsRepo _productDetailsRepo;

  IncreaseShareNumberUseCase({required ProductDetailsRepo productDetailsRepo})
      : _productDetailsRepo = productDetailsRepo;

  Future<Either<Failure, ProductDetailsEntity>> increaseShareNumber(num id) async =>
      _productDetailsRepo.increaseShareNumber(id);
}
