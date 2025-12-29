import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entity/notifications_entity.dart';
import '../repository/notifications_repo.dart';

class GetNotificationsUseCase {
  final NotificationsRepo _notificationsRepo;

  GetNotificationsUseCase({required NotificationsRepo notificationsRepo}) : _notificationsRepo = notificationsRepo;

  Future<Either<Failure, NotificationsEntity>> call() async => await _notificationsRepo.getNotifications();
}