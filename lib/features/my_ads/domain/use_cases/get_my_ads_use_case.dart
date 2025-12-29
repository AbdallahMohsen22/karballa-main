import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entities/my_ads_entity.dart';
import '../repositories/my_ads_repo.dart';

class GetMyAdsUseCase {
  final MyAdsRepo _myAdsRepo;

  GetMyAdsUseCase({required MyAdsRepo myAdsRepo}) : _myAdsRepo = myAdsRepo;

  Future<Either<Failure, MyAdsEntity>> call() async => await _myAdsRepo.getMyAds();
}