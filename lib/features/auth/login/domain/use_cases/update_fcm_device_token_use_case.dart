import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/fcm_model.dart';
import '../entities/fcm_entity.dart';
import '../repositories/login_repo.dart';

class UpdateFcmDeviceTokenUseCase {
  final LoginRepo _loginRepo;

  UpdateFcmDeviceTokenUseCase({required LoginRepo loginRepo}) : _loginRepo = loginRepo;

  Future<Either<Failure, FcmEntity>> call(FcmModel fcmModel) async => _loginRepo.updateFcmDeviceToken(fcmModel);
}