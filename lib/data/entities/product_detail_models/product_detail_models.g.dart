// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detail_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductDetailModelsImpl _$$ProductDetailModelsImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductDetailModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result:
          ProductDetailResult.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ProductDetailModelsImplToJson(
        _$ProductDetailModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$ProductDetailResultImpl _$$ProductDetailResultImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductDetailResultImpl(
      product:
          ProductDetailData.fromJson(json['product'] as Map<String, dynamic>),
      image: (json['image'] as List<dynamic>)
          .map((e) => ProductImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      offeringValue: (json['offering_value'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ProductDetailResultImplToJson(
        _$ProductDetailResultImpl instance) =>
    <String, dynamic>{
      'product': instance.product,
      'image': instance.image,
      'offering_value': instance.offeringValue,
    };

_$ProductImageImpl _$$ProductImageImplFromJson(Map<String, dynamic> json) =>
    _$ProductImageImpl(
      id: json['id'] as String,
      asset: json['asset'] as String,
      product_id: json['product_id'] as String,
      created_at: json['created_at'] as String?,
    );

Map<String, dynamic> _$$ProductImageImplToJson(_$ProductImageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'asset': instance.asset,
      'product_id': instance.product_id,
      'created_at': instance.created_at,
    };

_$ProductDetailDataImpl _$$ProductDetailDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductDetailDataImpl(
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

Map<String, dynamic> _$$ProductDetailDataImplToJson(
        _$ProductDetailDataImpl instance) =>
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
