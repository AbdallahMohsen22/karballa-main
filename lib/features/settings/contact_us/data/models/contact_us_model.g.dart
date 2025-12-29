// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsModel _$ContactUsModelFromJson(Map<String, dynamic> json) =>
    ContactUsModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      contactData: json['data'] == null
          ? null
          : ContactDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContactUsModelToJson(ContactUsModel instance) =>
    <String, dynamic>{};

ContactDataModel _$ContactDataModelFromJson(Map<String, dynamic> json) =>
    ContactDataModel(
      id: json['id'] as num?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      whatsappNumber: json['whatsapp_number'] as String?,
    );

Map<String, dynamic> _$ContactDataModelToJson(ContactDataModel instance) =>
    <String, dynamic>{};
