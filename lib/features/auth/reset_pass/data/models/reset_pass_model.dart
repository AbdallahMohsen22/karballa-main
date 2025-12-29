// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/reset_entity.dart';

part 'reset_pass_model.g.dart';

@JsonSerializable()
class ResetPassModel extends ResetPassEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? email;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final num? status;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final Map<String, dynamic>? error;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? otp;

  const ResetPassModel({
    this.status,
    this.success,
    this.error,
    this.email,
    this.otp,
  }) : super(
          status: status,
          success: success,
          error: error,
          email: email,
          otp: otp,
  );

  factory ResetPassModel.fromJson(Map<String, dynamic> json) =>
      _$ResetPassModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResetPassModelToJson(this);
}
