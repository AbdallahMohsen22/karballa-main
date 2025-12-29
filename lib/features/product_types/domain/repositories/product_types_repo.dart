
import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';

abstract class ProductTypesRepo {
  Future<Either<Failure, UnitEntity>> getProductsByType(UnitModel unitModel);
}