// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WishlistModelsImpl _$$WishlistModelsImplFromJson(Map<String, dynamic> json) =>
    _$WishlistModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>)
          .map((e) => WishlistData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$WishlistModelsImplToJson(
        _$WishlistModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$WishlistDataImpl _$$WishlistDataImplFromJson(Map<String, dynamic> json) =>
    _$WishlistDataImpl(
      data: WishlistElement.fromJson(json['data'] as Map<String, dynamic>),
      product:
          WishlistProduct.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$WishlistDataImplToJson(_$WishlistDataImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'product': instance.product,
    };

_$WishlistElementImpl _$$WishlistElementImplFromJson(
        Map<String, dynamic> json) =>
    _$WishlistElementImpl(
      id: json['id'] as String,
      product_id: json['product_id'] as String,
      user_id: json['user_id'] as String,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String?,
      deleted_at: json['deleted_at'] as String?,
    );

Map<String, dynamic> _$$WishlistElementImplToJson(
        _$WishlistElementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.product_id,
      'user_id': instance.user_id,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'deleted_at': instance.deleted_at,
    };

_$WishlistProductImpl _$$WishlistProductImplFromJson(
        Map<String, dynamic> json) =>
    _$WishlistProductImpl(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as String,
      width: json['width'] as String?,
      height: json['height'] as String?,
      length: json['length'] as String?,
      weight: json['weight'] as String?,
      brandId: json['brand_id'] as String?,
      materialId: json['material_id'] as String?,
      sku: (json['sku'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      deletedAt: json['deleted_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      conditionId: json['condition_id'] as String,
      image: (json['image'] as List<dynamic>).map((e) => e as String?).toList(),
      userId: json['user_id'] as String,
      categoryName: json['category_name'] as String?,
      conditionName: json['condition_name'] as String?,
      conditionCode: json['condition_code'] as String?,
      sellerFirstName: json['seller_firstname'] as String?,
      sellerLastName: json['seller_lastname'] as String?,
      sellerJoindate: json['seller_joindate'] as String?,
      brandName: json['brand_name'] as String?,
      materialName: json['material_name'] as String?,
    );

Map<String, dynamic> _$$WishlistProductImplToJson(
        _$WishlistProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'width': instance.width,
      'height': instance.height,
      'length': instance.length,
      'weight': instance.weight,
      'brand_id': instance.brandId,
      'material_id': instance.materialId,
      'sku': instance.sku,
      'created_at': instance.createdAt,
      'deleted_at': instance.deletedAt,
      'updated_at': instance.updatedAt,
      'condition_id': instance.conditionId,
      'image': instance.image,
      'user_id': instance.userId,
      'category_name': instance.categoryName,
      'condition_name': instance.conditionName,
      'condition_code': instance.conditionCode,
      'seller_firstname': instance.sellerFirstName,
      'seller_lastname': instance.sellerLastName,
      'seller_joindate': instance.sellerJoindate,
      'brand_name': instance.brandName,
      'material_name': instance.materialName,
    };
