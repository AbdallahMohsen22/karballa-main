import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../entity/notifications_entity.dart';

abstract class NotificationsRepo {
  Future<Either<Failure, NotificationsEntity>> getNotifications();
}