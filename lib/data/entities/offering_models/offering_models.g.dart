// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offering_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OfferingModelsImpl _$$OfferingModelsImplFromJson(Map<String, dynamic> json) =>
    _$OfferingModelsImpl(
      id: (json['id'] as num).toInt(),
      offer_price: json['offer_price'] as String,
      status: json['status'] as String,
      firebase_id: json['firebase_id'] as String,
      product_id: (json['product_id'] as num).toInt(),
    );

Map<String, dynamic> _$$OfferingModelsImplToJson(
        _$OfferingModelsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'offer_price': instance.offer_price,
      'status': instance.status,
      'firebase_id': instance.firebase_id,
      'product_id': instance.product_id,
    };
