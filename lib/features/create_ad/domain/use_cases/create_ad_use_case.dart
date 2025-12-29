import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/create_ad_model.dart';
import '../entities/create_ad_entity.dart';
import '../repositories/create_ad_repo.dart';

class CreateAdUseCase {
  final CreateAdRepo _createAdRepo;

  CreateAdUseCase({required CreateAdRepo createAdRepo}) : _createAdRepo = createAdRepo;

  Future<Either<Failure, CreateAdEntity>> call(CreateAdModel createAdModel) async => _createAdRepo.createAd(createAdModel);
}