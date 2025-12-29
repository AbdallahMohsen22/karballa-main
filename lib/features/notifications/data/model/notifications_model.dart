// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entity/notifications_entity.dart';

part 'notifications_model.g.dart';

@JsonSerializable()
class NotificationsModel extends NotificationsEntity {
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<NotificationDataModel>? notifications;

  const NotificationsModel({
    this.success,
    this.message,
    this.notifications,
  });

  factory NotificationsModel.fromJson(Map<String, dynamic> json) => _$NotificationsModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsModelToJson(this);
}

@JsonSerializable()
class NotificationDataModel extends NotificationDataEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "subject", includeFromJson: true, includeToJson: false)
  final String? subject;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "product_id", includeFromJson: true, includeToJson: false)
  final num? productId;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: "updated_at", includeFromJson: true, includeToJson: false)
  final DateTime? updatedAt;
  @JsonKey(name: "is_read", includeFromJson: true, includeToJson: false)
  final num? isRead;

  const NotificationDataModel({
    this.id,
    this.subject,
    this.message,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.isRead,
  });

  factory NotificationDataModel.fromJson(Map<String, dynamic> json) => _$NotificationDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataModelToJson(this);
}
