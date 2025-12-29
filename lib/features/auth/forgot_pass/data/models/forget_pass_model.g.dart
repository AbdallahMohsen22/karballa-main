// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forget_pass_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgetPassModel _$ForgetPassModelFromJson(Map<String, dynamic> json) =>
    ForgetPassModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ForgetPassModelToJson(ForgetPassModel instance) =>
    <String, dynamic>{
      'phone': instance.phone,
    };

DataModel _$DataModelFromJson(Map<String, dynamic> json) => DataModel(
      role: json['role'] as String?,
    );

Map<String, dynamic> _$DataModelToJson(DataModel instance) =>
    <String, dynamic>{};
