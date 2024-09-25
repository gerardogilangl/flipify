// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WishlistModelsImpl _$$WishlistModelsImplFromJson(Map<String, dynamic> json) =>
    _$WishlistModelsImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => WishlistData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$WishlistModelsImplToJson(
        _$WishlistModelsImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$WishlistDataImpl _$$WishlistDataImplFromJson(Map<String, dynamic> json) =>
    _$WishlistDataImpl(
      id: (json['id'] as num).toInt(),
      productDetail: WishlistProductDetail.fromJson(
          json['product_detail'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$WishlistDataImplToJson(_$WishlistDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_detail': instance.productDetail,
    };

_$WishlistProductDetailImpl _$$WishlistProductDetailImplFromJson(
        Map<String, dynamic> json) =>
    _$WishlistProductDetailImpl(
      id: (json['id'] as num).toInt(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      price: (json['price'] as num).toDouble(),
      seller: json['seller'] == null
          ? null
          : ProductSeller.fromJson(json['seller'] as Map<String, dynamic>),
      title: json['title'] as String,
    );

Map<String, dynamic> _$$WishlistProductDetailImplToJson(
        _$WishlistProductDetailImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'images': instance.images,
      'price': instance.price,
      'seller': instance.seller,
      'title': instance.title,
    };
