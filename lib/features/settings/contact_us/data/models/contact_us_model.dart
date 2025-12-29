// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/contact_us_entity.dart';

part 'contact_us_model.g.dart';

@JsonSerializable()
class ContactUsModel extends ContactUsEntity {
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final ContactDataModel? contactData;

  const ContactUsModel({
    this.success,
    this.message,
    this.contactData,
  });

  factory ContactUsModel.fromJson(Map<String, dynamic> json) => _$ContactUsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactUsModelToJson(this);
}

@JsonSerializable()
class ContactDataModel extends ContactDataEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "email", includeFromJson: true, includeToJson: false)
  final String? email;
  @JsonKey(name: "address", includeFromJson: true, includeToJson: false)
  final String? address;
  @JsonKey(name: "whatsapp_number", includeFromJson: true, includeToJson: false)
  final String? whatsappNumber;

  const ContactDataModel({
    this.id,
    this.phone,
    this.email,
    this.address,
    this.whatsappNumber,
  });

  factory ContactDataModel.fromJson(Map<String, dynamic> json) => _$ContactDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactDataModelToJson(this);
}
