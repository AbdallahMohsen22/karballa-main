import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/repositories/featured_ads_repo.dart';

class FeaturedAdsRepoImpl implements FeaturedAdsRepo {
  final ApiClient _featuredAdsService;

  FeaturedAdsRepoImpl({required ApiClient featuredAdsService}) : _featuredAdsService = featuredAdsService;

  @override
  Future<Either<Failure, UnitEntity>> getFeaturedAds(UnitModel unitModel) async {
    return await executeAndHandleError(() => _featuredAdsService.getFeaturedAds(unitModel.page ?? 1));
  }
}