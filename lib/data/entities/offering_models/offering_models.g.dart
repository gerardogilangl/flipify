// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offering_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OfferingModelsImpl _$$OfferingModelsImplFromJson(Map<String, dynamic> json) =>
    _$OfferingModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => OfferingData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$OfferingModelsImplToJson(
        _$OfferingModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$OfferingDataImpl _$$OfferingDataImplFromJson(Map<String, dynamic> json) =>
    _$OfferingDataImpl(
      id: json['id'] as String,
      chat_id: json['chat_id'] as String,
      value: (json['value'] as num).toInt(),
      buyer_id: json['buyer_id'] as String,
      status: (json['status'] as num).toInt(),
      product_id: json['product_id'] as String,
      created_at: json['created_at'] as String,
    );

Map<String, dynamic> _$$OfferingDataImplToJson(_$OfferingDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chat_id': instance.chat_id,
      'value': instance.value,
      'buyer_id': instance.buyer_id,
      'status': instance.status,
      'product_id': instance.product_id,
      'created_at': instance.created_at,
    };
