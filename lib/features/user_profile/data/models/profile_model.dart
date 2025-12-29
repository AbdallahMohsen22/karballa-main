// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/profile_entity.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel extends ProfileEntity {
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "first_name", includeFromJson: false, includeToJson: true)
  final String? firstName;
  @JsonKey(name: "second_name", includeFromJson: true, includeToJson: true)
  final String? lastName;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: true)
  final String? phone;
  @JsonKey(name: "avatar", includeFromJson: true, includeToJson: true)
  final String? profileImage;
  @JsonKey(name: "_method", includeFromJson: true, includeToJson: true)
  final String? method;

  const ProfileModel({
    this.success,
    this.message,
    this.firstName,
    this.lastName,
    this.phone,
    this.profileImage,
    this.method,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);

}