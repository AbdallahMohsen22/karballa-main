//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/register_entity.dart';

part 'register_model.g.dart';

@JsonSerializable()
class RegisterModel extends RegisterEntity {
  @JsonKey(name: 'first_name', includeFromJson: false, includeToJson: true, includeIfNull: false)
  final String? firstName;
  @JsonKey(name: 'last_name', includeFromJson: false, includeToJson: true, includeIfNull: false)
  final String? lastName;
  @JsonKey(name: 'office_name', includeFromJson: false, includeToJson: true, includeIfNull: false)
  final String? officeName;
  @JsonKey(name: 'address', includeFromJson: false, includeToJson: true, includeIfNull: false)
  final String? officeAddress;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? phone;
  @JsonKey(name: 'password', includeFromJson: false, includeToJson: true)
  final String? pass;
  @JsonKey(
      name: 'password_confirmation',
      includeFromJson: false,
      includeToJson: true)
  final String? confirmPass;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final RegisterDataModel? data;


  const RegisterModel({
    this.firstName,
    this.lastName,
    this.officeName,
    this.officeAddress,
    this.phone,
    this.pass,
    this.confirmPass,
    this.success,
    this.message,
    this.data
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterModelToJson(this);
}

@JsonSerializable()
class RegisterDataModel extends RegisterDataEntity{
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? otp;

  const RegisterDataModel({
    this.phone,
    this.otp,
  });

  factory RegisterDataModel.fromJson(Map<String, dynamic> json) => _$RegisterDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterDataModelToJson(this);
}
