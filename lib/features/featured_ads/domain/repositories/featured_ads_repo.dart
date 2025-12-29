import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';

abstract class FeaturedAdsRepo {
  Future<Either<Failure, UnitEntity>> getFeaturedAds(UnitModel unitModel);
}