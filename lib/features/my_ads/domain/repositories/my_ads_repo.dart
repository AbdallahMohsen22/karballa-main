
import 'package:dartz/dartz.dart';


import '../../../../core/core.dart';
import '../../data/models/delete_my_ad_model.dart';
import '../../data/models/status_model.dart';
import '../entities/delete_my_ad_entity.dart';
import '../entities/my_ads_entity.dart';
import '../entities/status_entity.dart';

abstract class MyAdsRepo {
  Future<Either<Failure, MyAdsEntity>> getMyAds();
  Future<Either<Failure, StatusEntity>> changeMyAdStatus(StatusModel statusModel);
  Future<Either<Failure, DeleteMyAdEntity>> deleteMyAd(DeleteMyAdModel deleteMyAdModel);
}