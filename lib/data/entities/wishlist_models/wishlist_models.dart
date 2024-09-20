import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';

part 'wishlist_models.g.dart';
part 'wishlist_models.freezed.dart';

@freezed
class WishlistModels with _$WishlistModels {
  factory WishlistModels({
    required List<WishlistData> data,
  }) = _WishlistModels;

  factory WishlistModels.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelsFromJson(json);
}

@freezed
class WishlistData with _$WishlistData {
  factory WishlistData({
    required String brand,
    required int? category_id,
    required String condition,
    required String created_at,
    required String description,
    required int dimension_height,
    required int dimension_length,
    required int dimension_weight,
    required int dimension_width,
    required int id,
    required List<String> images,
    required String material,
    required String price,
    required ProductSeller seller,
    required String sku,
    required int stock,
    required List<String> tags,
    required String title,
  }) = _WishlistData;

  factory WishlistData.fromJson(Map<String, dynamic> json) =>
      _$WishlistDataFromJson(json);
}
