
import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/delete_my_ad_model.dart';
import '../entities/delete_my_ad_entity.dart';
import '../repositories/my_ads_repo.dart';

class DeleteMyAdUseCase {
  final MyAdsRepo _myAdsRepo;

  DeleteMyAdUseCase({required MyAdsRepo myAdsRepo}) : _myAdsRepo = myAdsRepo;

  Future<Either<Failure, DeleteMyAdEntity>> call(DeleteMyAdModel deleteMyAdModel) async => await _myAdsRepo.deleteMyAd(deleteMyAdModel);

}