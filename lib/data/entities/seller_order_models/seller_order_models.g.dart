// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_order_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SellerOrderModelsImpl _$$SellerOrderModelsImplFromJson(
        Map<String, dynamic> json) =>
    _$SellerOrderModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>)
          .map((e) => SellerOrderResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SellerOrderModelsImplToJson(
        _$SellerOrderModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$SellerOrderResultImpl _$$SellerOrderResultImplFromJson(
        Map<String, dynamic> json) =>
    _$SellerOrderResultImpl(
      buyer: SellerOrderUser.fromJson(json['buyer'] as Map<String, dynamic>),
      order: SellerOrderData.fromJson(json['order'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SellerOrderResultImplToJson(
        _$SellerOrderResultImpl instance) =>
    <String, dynamic>{
      'buyer': instance.buyer,
      'order': instance.order,
    };

_$SellerOrderUserImpl _$$SellerOrderUserImplFromJson(
        Map<String, dynamic> json) =>
    _$SellerOrderUserImpl(
      username: json['username'] as String,
      email: json['email'] as String,
      first_name: json['first_name'] as String,
      last_name: json['last_name'] as String,
      profile_picture: json['profile_picture'] as String,
      is_verified: json['is_verified'] as bool,
      created_at: json['created_at'] as String,
      id: json['id'] as String,
    );

Map<String, dynamic> _$$SellerOrderUserImplToJson(
        _$SellerOrderUserImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'profile_picture': instance.profile_picture,
      'is_verified': instance.is_verified,
      'created_at': instance.created_at,
      'id': instance.id,
    };

_$SellerOrderDataImpl _$$SellerOrderDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SellerOrderDataImpl(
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
      order_date: json['order_date'] as String,
      status: json['status'] as String,
      subtotal: json['subtotal'] as String,
      payment_method: json['payment_method'] as String,
      address_id: json['address_id'] as String,
      delivery_type: json['delivery_type'] as String,
      product_image: (json['product_image'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$SellerOrderDataImplToJson(
        _$SellerOrderDataImpl instance) =>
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
      'order_date': instance.order_date,
      'status': instance.status,
      'subtotal': instance.subtotal,
      'payment_method': instance.payment_method,
      'address_id': instance.address_id,
      'delivery_type': instance.delivery_type,
      'product_image': instance.product_image,
    };
