//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/verify_account_entity.dart';

part 'verify_account_model.g.dart';

@JsonSerializable()
class VerifyAccountModel extends VerifyAccountEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? phone;
  @JsonKey(name: 'otp', includeFromJson: false, includeToJson: true)
  final num? code;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String?  message;

  const VerifyAccountModel({
    this.phone,
    this.code,
    this.success,
    this.message,
  });

  factory VerifyAccountModel.fromJson(Map<String, dynamic> json) => _$VerifyAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyAccountModelToJson(this);
}
