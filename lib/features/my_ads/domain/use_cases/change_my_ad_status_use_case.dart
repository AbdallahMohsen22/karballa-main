
import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/status_model.dart';
import '../entities/status_entity.dart';
import '../repositories/my_ads_repo.dart';

class ChangeMyAdStatusUseCase {
  final MyAdsRepo _myAdsRepo;

  ChangeMyAdStatusUseCase({required MyAdsRepo myAdsRepo}) : _myAdsRepo = myAdsRepo;


  Future<Either<Failure, StatusEntity>> call(StatusModel statusModel) async => await _myAdsRepo.changeMyAdStatus(statusModel);

}