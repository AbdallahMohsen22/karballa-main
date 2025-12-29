// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_pass_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePassModel _$ChangePassModelFromJson(Map<String, dynamic> json) =>
    ChangePassModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ChangePassModelToJson(ChangePassModel instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'password': instance.pass,
      'password_confirmation': instance.confirmPass,
    };
