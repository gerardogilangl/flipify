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
    required int id,
    @JsonKey(name: 'product_detail')
    required WishlistProductDetail productDetail,
  }) = _WishlistData;

  factory WishlistData.fromJson(Map<String, dynamic> json) =>
      _$WishlistDataFromJson(json);
}

@freezed
class WishlistProductDetail with _$WishlistProductDetail {
  factory WishlistProductDetail({
    required int id,
    required List<String> images,
    required double price,
    required ProductSeller? seller,
    required String title,
  }) = _WishlistProductDetail;

  factory WishlistProductDetail.fromJson(Map<String, dynamic> json) =>
      _$WishlistProductDetailFromJson(json);
}
