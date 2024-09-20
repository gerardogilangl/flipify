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
      brand: json['brand'] as String,
      category_id: (json['category_id'] as num?)?.toInt(),
      condition: json['condition'] as String,
      created_at: json['created_at'] as String,
      description: json['description'] as String,
      dimension_height: (json['dimension_height'] as num).toInt(),
      dimension_length: (json['dimension_length'] as num).toInt(),
      dimension_weight: (json['dimension_weight'] as num).toInt(),
      dimension_width: (json['dimension_width'] as num).toInt(),
      id: (json['id'] as num).toInt(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      material: json['material'] as String,
      price: json['price'] as String,
      seller: ProductSeller.fromJson(json['seller'] as Map<String, dynamic>),
      sku: json['sku'] as String,
      stock: (json['stock'] as num).toInt(),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      title: json['title'] as String,
    );

Map<String, dynamic> _$$WishlistDataImplToJson(_$WishlistDataImpl instance) =>
    <String, dynamic>{
      'brand': instance.brand,
      'category_id': instance.category_id,
      'condition': instance.condition,
      'created_at': instance.created_at,
      'description': instance.description,
      'dimension_height': instance.dimension_height,
      'dimension_length': instance.dimension_length,
      'dimension_weight': instance.dimension_weight,
      'dimension_width': instance.dimension_width,
      'id': instance.id,
      'images': instance.images,
      'material': instance.material,
      'price': instance.price,
      'seller': instance.seller,
      'sku': instance.sku,
      'stock': instance.stock,
      'tags': instance.tags,
      'title': instance.title,
    };
