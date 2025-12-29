// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      lastName: json['second_name'] as String?,
      phone: json['phone'] as String?,
      profileImage: json['avatar'] as String?,
      method: json['_method'] as String?,
    );

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'second_name': instance.lastName,
      'phone': instance.phone,
      'avatar': instance.profileImage,
      '_method': instance.method,
    };
