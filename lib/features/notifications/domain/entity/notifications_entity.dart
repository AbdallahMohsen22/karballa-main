import 'package:equatable/equatable.dart';

class NotificationsEntity extends Equatable {
  final bool? success;
  final String? message;
  final List<NotificationDataEntity>? notifications;

  const NotificationsEntity({
    this.success,
    this.message,
    this.notifications,
  });

  @override
  List<Object?> get props => [success, message, notifications];
}

class NotificationDataEntity extends Equatable {
  final num? id;
  final String? subject;
  final String? message;
  final num? productId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final num? isRead;

  const NotificationDataEntity({
    this.id,
    this.subject,
    this.message,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.isRead,
  });

  @override
  List<Object?> get props =>
      [id, subject, message, productId, createdAt, updatedAt, isRead,];

}
