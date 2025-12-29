// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_registered_email_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckRegisteredEmailModel _$CheckRegisteredEmailModelFromJson(
        Map<String, dynamic> json) =>
    CheckRegisteredEmailModel(
      status: json['status'] as num?,
      success: json['success'] as String?,
      error: json['error'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CheckRegisteredEmailModelToJson(
        CheckRegisteredEmailModel instance) =>
    <String, dynamic>{
      'email': instance.email,
    };
