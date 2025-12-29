import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../repositories/featured_ads_repo.dart';

class GetFeaturedAdsUseCase {
  final FeaturedAdsRepo _featuredAdsRepo;

  GetFeaturedAdsUseCase({required FeaturedAdsRepo featuredAdsRepo}) : _featuredAdsRepo = featuredAdsRepo;

  Future<Either<Failure, UnitEntity>> call(UnitModel unitModel) async => _featuredAdsRepo.getFeaturedAds(unitModel);
}