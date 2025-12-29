//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../../../core/shared/models/user_data_model.dart';
import '../../domain/entities/login_entity.dart';

part 'login_model.g.dart';

@JsonSerializable()
class LoginModel extends LoginEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? phone;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? password;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final UserData? userData;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final Map<String, dynamic>? error;

  const LoginModel({
    this.phone,
    this.password,
    this.success,
    this.message,
    this.userData,
    this.error,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);


}
