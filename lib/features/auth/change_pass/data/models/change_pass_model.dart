//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/change_pass_entity.dart';

part 'change_pass_model.g.dart';

@JsonSerializable()
class ChangePassModel extends ChangePassEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? phone;
  @JsonKey(name: 'password', includeFromJson: false, includeToJson: true)
  final String? pass;
  @JsonKey(
      name: 'password_confirmation', includeFromJson: false, includeToJson: true)
  final String? confirmPass;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? message;


  const ChangePassModel({
    this.phone,
    this.pass,
    this.confirmPass,
    this.success,
    this.message,
  }) : super(
          phone: phone,
          pass: pass,
          confirmPass: confirmPass,
    success: success,
          message: message,
        );

  factory ChangePassModel.fromJson(Map<String, dynamic> json) => _$ChangePassModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChangePassModelToJson(this);
}
