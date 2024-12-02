import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';

part 'wishlist_models.g.dart';
part 'wishlist_models.freezed.dart';

@freezed
class WishlistModels with _$WishlistModels {
  factory WishlistModels({
    required bool status,
    required String message,
    required List<WishlistData> result,
  }) = _WishlistModels;

  factory WishlistModels.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelsFromJson(json);
}

@freezed
class WishlistData with _$WishlistData {
  factory WishlistData({
    required WishlistElement data,
    required WishlistProduct product,
  }) = _WishlistData;

  factory WishlistData.fromJson(Map<String, dynamic> json) =>
      _$WishlistDataFromJson(json);
}

@freezed
class WishlistElement with _$WishlistElement {
  factory WishlistElement({
    required String id,
    required String product_id,
    required String user_id,
    required String created_at,
    required String? updated_at,
    required String? deleted_at,
  }) = _WishlistElement;

  factory WishlistElement.fromJson(Map<String, dynamic> json) =>
      _$WishlistElementFromJson(json);
}

@freezed
class WishlistProduct with _$WishlistProduct {
  factory WishlistProduct({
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
    @JsonKey(name: 'image') required List<String?> image,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'category_name') required String? categoryName,
    @JsonKey(name: 'condition_name') required String? conditionName,
    @JsonKey(name: 'condition_code') required String? conditionCode,
    @JsonKey(name: 'seller_firstname') required String? sellerFirstName,
    @JsonKey(name: 'seller_lastname') required String? sellerLastName,
    @JsonKey(name: 'seller_joindate') required String? sellerJoindate,
    @JsonKey(name: 'brand_name') required String? brandName,
    @JsonKey(name: 'material_name') required String? materialName,
  }) = _WishlistProduct;

  factory WishlistProduct.fromJson(Map<String, dynamic> json) =>
      _$WishlistProductFromJson(json);
}
