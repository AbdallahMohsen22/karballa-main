import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/Product_details_entity.dart';

abstract class ProductDetailsRepo {
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails(num id);
  Future<Either<Failure, ProductDetailsEntity>> increaseShareNumber(num id);
}