import 'package:dartz/dartz.dart';
import 'package:karballa/features/my_ads/data/models/delete_my_ad_model.dart';
import 'package:karballa/features/my_ads/data/models/status_model.dart';
import 'package:karballa/features/my_ads/domain/entities/delete_my_ad_entity.dart';
import 'package:karballa/features/my_ads/domain/entities/my_ads_entity.dart';
import 'package:karballa/features/my_ads/domain/entities/status_entity.dart';
import 'package:karballa/features/my_ads/domain/repositories/my_ads_repo.dart';

import '../../../../core/core.dart';

class MyAdsRepoImpl implements MyAdsRepo {
  final ApiClient _myAdsService;

  MyAdsRepoImpl({required ApiClient myAdsService})
      : _myAdsService = myAdsService;

  @override
  Future<Either<Failure, StatusEntity>> changeMyAdStatus(
      StatusModel statusModel) async {
    return await executeAndHandleError(
      () => _myAdsService.changeMyAdStatus(
        AppVars.bearerToken,
        statusModel,
      ),
    );
  }

  @override
  Future<Either<Failure, DeleteMyAdEntity>> deleteMyAd(
      DeleteMyAdModel deleteMyAdModel) async {
    return await executeAndHandleError(
      () => _myAdsService.deleteMyAd(AppVars.bearerToken, deleteMyAdModel),
    );
  }

  @override
  Future<Either<Failure, MyAdsEntity>> getMyAds() async {
    return await executeAndHandleError(
      () => _myAdsService.getMyAds(AppVars.bearerToken),
    );
  }
}
