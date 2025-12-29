// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_pass_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPassModel _$ResetPassModelFromJson(Map<String, dynamic> json) =>
    ResetPassModel(
      status: json['status'] as num?,
      success: json['success'] as bool?,
      error: json['error'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ResetPassModelToJson(ResetPassModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'otp': instance.otp,
    };
