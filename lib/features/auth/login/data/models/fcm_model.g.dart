// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FcmModel _$FcmModelFromJson(Map<String, dynamic> json) => FcmModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$FcmModelToJson(FcmModel instance) => <String, dynamic>{
      'fcm_device_token': instance.fcmDeviceToken,
    };
