//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/forget_pass_entity.dart';

part 'forget_pass_model.g.dart';

@JsonSerializable()
class ForgetPassModel extends ForgetPassEntity {
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? phone;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final DataModel? data;

  const ForgetPassModel({
    this.phone,
    this.success,
    this.message,
    this.data,
  });

  factory ForgetPassModel.fromJson(Map<String, dynamic> json) =>
      _$ForgetPassModelFromJson(json);

  Map<String, dynamic> toJson() => _$ForgetPassModelToJson(this);
}

@JsonSerializable()
class DataModel extends DataEntity {
  @JsonKey(name: "role", includeFromJson: true, includeToJson: false)
  final String? role;

  const DataModel({
    this.role,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DataModelToJson(this);
}
