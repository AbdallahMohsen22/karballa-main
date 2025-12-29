// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserDataImpl _$$UserDataImplFromJson(Map<String, dynamic> json) =>
    _$UserDataImpl(
      id: json['id'] as num? ?? 001,
      firstName: json['first_name'] as String? ?? "John",
      lastName: json['last_name'] as String? ?? "Doe",
      avatar: json['avatar'] as String? ?? "",
      phone: json['phone'] as String? ?? "+000000000000",
      address: json['address'] as String? ?? "",
      phoneVerifiedAt: json['phone_verified_at'] as String? ?? "",
      fcmDeviceToken: json['fcm_device_token'] as String? ?? "",
      status: json['status'] as num? ?? 0,
      accessToken: json['accessToken'] as String? ?? "",
    );

Map<String, dynamic> _$$UserDataImplToJson(_$UserDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': instance.avatar,
      'phone': instance.phone,
      'address': instance.address,
      'phone_verified_at': instance.phoneVerifiedAt,
      'fcm_device_token': instance.fcmDeviceToken,
      'status': instance.status,
      'accessToken': instance.accessToken,
    };
