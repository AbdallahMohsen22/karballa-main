import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/entity/notifications_entity.dart';
import '../../domain/repository/notifications_repo.dart';

class NotificationsRepoImpl implements NotificationsRepo {
  final ApiClient _notificationsService;

  NotificationsRepoImpl({required ApiClient notificationsService})
      : _notificationsService = notificationsService;

  @override
  Future<Either<Failure, NotificationsEntity>> getNotifications() async {
    return await executeAndHandleError(
      () => _notificationsService.getNotifications(AppVars.bearerToken),
    );
  }
}
