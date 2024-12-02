// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';

part 'product_detail_models.g.dart';
part 'product_detail_models.freezed.dart';

@freezed
class ProductDetailModels with _$ProductDetailModels {
  ProductDetailModels._();
  factory ProductDetailModels({
    required bool status,
    required String message,
    required ProductDetailResult result,
  }) = _ProductDetailModels;

  factory ProductDetailModels.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailModelsFromJson(json);
}

@freezed
class ProductDetailResult with _$ProductDetailResult {
  ProductDetailResult._();

  factory ProductDetailResult({
    required ProductDetailData product,
    required List<ProductImage> image,
    @JsonKey(name: 'offering_value') required int? offeringValue,
  }) = _ProductDetailResult;

  factory ProductDetailResult.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailResultFromJson(json);
}

@freezed
class ProductImage with _$ProductImage {
  ProductImage._();

  factory ProductImage({
    required String id,
    required String asset,
    required String product_id,
    required String? created_at,
  }) = _ProductImage;

  factory ProductImage.fromJson(Map<String, dynamic> json) =>
      _$ProductImageFromJson(json);
}

@freezed
class ProductDetailData with _$ProductDetailData {
  ProductDetailData._();

  factory ProductDetailData({
    required String id,
    @JsonKey(name: 'category_id') required String categoryId,
    required String title,
    required String description,
    required String price,
    @JsonKey(name: 'width') required String? width,
    @JsonKey(name: 'height') required String? height,
    @JsonKey(name: 'length') required String? length,
    @JsonKey(name: 'weight') required String? weight,
    @JsonKey(name: 'brand_id') required String? brandId,
    @JsonKey(name: 'material_id') required String? materialId,
    required int? sku,
    @JsonKey(name: 'created_at') required String? createdAt,
    @JsonKey(name: 'deleted_at') required String? deletedAt,
    @JsonKey(name: 'updated_at') required String? updatedAt,
    @JsonKey(name: 'condition_id') required String conditionId,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'category_name') required String? categoryName,
    @JsonKey(name: 'condition_name') required String? conditionName,
    @JsonKey(name: 'condition_code') required String? conditionCode,
    @JsonKey(name: 'seller_firstname') required String? sellerFirstName,
    @JsonKey(name: 'seller_lastname') required String? sellerLastName,
    @JsonKey(name: 'seller_joindate') required String? sellerJoindate,
    @JsonKey(name: 'brand_name') required String? brandName,
    @JsonKey(name: 'material_name') required String? materialName,
  }) = _ProductDetailData;

  factory ProductDetailData.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailDataFromJson(json);
}
