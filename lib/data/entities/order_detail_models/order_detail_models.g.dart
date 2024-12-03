// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_detail_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderDetailModelsImpl _$$OrderDetailModelsImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderDetailModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result:
          OrderDetailResult.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OrderDetailModelsImplToJson(
        _$OrderDetailModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$OrderDetailResultImpl _$$OrderDetailResultImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderDetailResultImpl(
      data: OrderDetailData.fromJson(json['data'] as Map<String, dynamic>),
      product: (json['product'] as List<dynamic>)
          .map((e) => OrderDetailProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$OrderDetailResultImplToJson(
        _$OrderDetailResultImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'product': instance.product,
    };

_$OrderDetailDataImpl _$$OrderDetailDataImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderDetailDataImpl(
      id: json['id'] as String,
      user_id: json['user_id'] as String,
      order_date: json['order_date'] as String,
      status: json['status'] as String,
      subtotal: json['subtotal'] as String,
      payment_method: json['payment_method'] as String,
      address_id: json['address_id'] as String,
      delivery_type: json['delivery_type'] as String,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$OrderDetailDataImplToJson(
        _$OrderDetailDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'order_date': instance.order_date,
      'status': instance.status,
      'subtotal': instance.subtotal,
      'payment_method': instance.payment_method,
      'address_id': instance.address_id,
      'delivery_type': instance.delivery_type,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };

_$OrderDetailProductImpl _$$OrderDetailProductImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderDetailProductImpl(
      id: json['id'] as String,
      product_id: json['product_id'] as String,
      order_shipping_id: json['order_shipping_id'] as String,
      qty: (json['qty'] as num).toInt(),
      price: json['price'] as String,
      total: (json['total'] as num).toInt(),
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String?,
      order_id: json['order_id'] as String,
      seller_id: json['seller_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      width: json['width'] as String,
      length: json['length'] as String,
      height: json['height'] as String,
      weight: json['weight'] as String,
      sku: (json['sku'] as num).toInt(),
      deleted_at: json['deleted_at'] as String?,
      user_id: json['user_id'] as String,
      category_id: json['category_id'] as String,
      condition_id: json['condition_id'] as String,
      brand_id: json['brand_id'] as String,
      material_id: json['material_id'] as String,
      shipping_id: json['shipping_id'] as String,
      from_address_id: json['from_address_id'] as String,
      to_address_id: json['to_address_id'] as String,
      status: json['status'] as String,
      product_image: (json['product_image'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$OrderDetailProductImplToJson(
        _$OrderDetailProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.product_id,
      'order_shipping_id': instance.order_shipping_id,
      'qty': instance.qty,
      'price': instance.price,
      'total': instance.total,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'order_id': instance.order_id,
      'seller_id': instance.seller_id,
      'title': instance.title,
      'description': instance.description,
      'width': instance.width,
      'length': instance.length,
      'height': instance.height,
      'weight': instance.weight,
      'sku': instance.sku,
      'deleted_at': instance.deleted_at,
      'user_id': instance.user_id,
      'category_id': instance.category_id,
      'condition_id': instance.condition_id,
      'brand_id': instance.brand_id,
      'material_id': instance.material_id,
      'shipping_id': instance.shipping_id,
      'from_address_id': instance.from_address_id,
      'to_address_id': instance.to_address_id,
      'status': instance.status,
      'product_image': instance.product_image,
    };
