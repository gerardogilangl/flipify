// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_method_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShippingMethodModelsImpl _$$ShippingMethodModelsImplFromJson(
        Map<String, dynamic> json) =>
    _$ShippingMethodModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>)
          .map((e) => ShippingMethodData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ShippingMethodModelsImplToJson(
        _$ShippingMethodModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$ShippingMethodDataImpl _$$ShippingMethodDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ShippingMethodDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      image: json['image'] as String,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$ShippingMethodDataImplToJson(
        _$ShippingMethodDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'image': instance.image,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };
