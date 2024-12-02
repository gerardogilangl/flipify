// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_address_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeliveryAddressModelsImpl _$$DeliveryAddressModelsImplFromJson(
        Map<String, dynamic> json) =>
    _$DeliveryAddressModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>)
          .map((e) => DeliveryAddressData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DeliveryAddressModelsImplToJson(
        _$DeliveryAddressModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$DeliveryAddressDataImpl _$$DeliveryAddressDataImplFromJson(
        Map<String, dynamic> json) =>
    _$DeliveryAddressDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      city: json['city'] as String,
      postal_code: json['postal_code'] as String?,
      address: json['address'] as String?,
      notes: json['notes'] as String?,
      user_id: json['user_id'] as String,
      is_primary: json['is_primary'] as bool,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      created_at: json['created_at'] as String?,
      updated_at: json['updated_at'] as String?,
      deleted_at: json['deleted_at'] as String?,
    );

Map<String, dynamic> _$$DeliveryAddressDataImplToJson(
        _$DeliveryAddressDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'city': instance.city,
      'postal_code': instance.postal_code,
      'address': instance.address,
      'notes': instance.notes,
      'user_id': instance.user_id,
      'is_primary': instance.is_primary,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'deleted_at': instance.deleted_at,
    };
