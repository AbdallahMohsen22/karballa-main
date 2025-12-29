// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/delete_account_entity.dart';

part 'delete_account_model.g.dart';

@JsonSerializable()
class DeleteAccountModel extends DeleteAccountEntity {
  @JsonKey(name: "_method", includeFromJson: false, includeToJson: true)
  final String? method;
  @JsonKey(name: "status", includeFromJson: true, includeToJson: false)
  final num? status;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;

  const DeleteAccountModel({
    this.method,
    this.status,
    this.message,
  });

  factory DeleteAccountModel.fromJson(Map<String, dynamic> json) => _$DeleteAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteAccountModelToJson(this);

}