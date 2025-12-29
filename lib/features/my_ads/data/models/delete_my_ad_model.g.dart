// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_my_ad_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteMyAdModel _$DeleteMyAdModelFromJson(Map<String, dynamic> json) =>
    DeleteMyAdModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DeleteMyAdModelToJson(DeleteMyAdModel instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'reason': instance.reason,
    };
