//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/check_registered_email_entity.dart';

part 'check_registered_email_model.g.dart';

@JsonSerializable()
class CheckRegisteredEmailModel extends CheckRegisteredEmailEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? email;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final num? status;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final Map<String, dynamic>? error;

  const CheckRegisteredEmailModel({
    this.email,
    this.status,
    this.success,
    this.error,
  });

  factory CheckRegisteredEmailModel.fromJson(Map<String, dynamic> json) => _$CheckRegisteredEmailModelFromJson(json);
  Map<String, dynamic> toJson() => _$CheckRegisteredEmailModelToJson(this);
}
