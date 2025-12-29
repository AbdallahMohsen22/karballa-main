// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyAccountModel _$VerifyAccountModelFromJson(Map<String, dynamic> json) =>
    VerifyAccountModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$VerifyAccountModelToJson(VerifyAccountModel instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'otp': instance.code,
    };
