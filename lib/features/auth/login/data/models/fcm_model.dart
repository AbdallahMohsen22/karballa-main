//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/fcm_entity.dart';

part 'fcm_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FcmModel extends FcmEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? fcmDeviceToken;
  @JsonKey(includeToJson: false)
  final bool? success;
  @JsonKey(includeToJson: false)
  final String? message;

  const FcmModel({
    this.fcmDeviceToken,
    this.success,
    this.message,
  });

  factory FcmModel.fromJson(Map<String, dynamic> json) => _$FcmModelFromJson(json);

  Map<String, dynamic> toJson() => _$FcmModelToJson(this);



}
