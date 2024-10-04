import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'product_models.g.dart';
part 'product_models.freezed.dart';

@freezed
class ProductModels extends HiveObject with _$ProductModels {
  ProductModels._();

  @HiveType(typeId: 1)
  factory ProductModels({
    @HiveField(0) required List<ProductData> products,
  }) = _ProductModels;

  factory ProductModels.fromJson(Map<String, dynamic> json) =>
      _$ProductModelsFromJson(json);
}

@freezed
class ProductData extends HiveObject with _$ProductData {
  ProductData._();

  @HiveType(typeId: 2)
  factory ProductData(
      {@HiveField(0) required int id,
      @HiveField(1) @JsonKey(name: 'category_id') required int? categoryId,
      @HiveField(2) required String title,
      @HiveField(3) required String description,
      @HiveField(4) required String price,
      @HiveField(5)
      @JsonKey(name: 'dimension_width')
      required num dimensionWidth,
      @HiveField(6)
      @JsonKey(name: 'dimension_height')
      required num dimensionHeight,
      @HiveField(7)
      @JsonKey(name: 'dimension_length')
      required num dimensionLength,
      @HiveField(8)
      @JsonKey(name: 'dimension_weight')
      required num dimensionWeight,
      @HiveField(9) required String brand,
      @HiveField(10) required String material,
      @HiveField(11) required int stock,
      @HiveField(12) required String sku,
      @HiveField(13) required List<String> tags,
      @HiveField(14) required String condition,
      @HiveField(15) required ProductSeller seller,
      @HiveField(16) @JsonKey(name: 'created_at') required String createdAt,
      @HiveField(17) required List<ProductImage> images,
      @HiveField(18)
      @JsonKey(name: 'price_deal')
      required String? priceDeal}) = _ProductData;

  factory ProductData.fromJson(Map<String, dynamic> json) =>
      _$ProductDataFromJson(json);
}

@freezed
class ProductImage extends HiveObject with _$ProductImage {
  ProductImage._();

  @HiveType(typeId: 3)
  factory ProductImage({
    @HiveField(0) required int id,
    @HiveField(2) required String image,
  }) = _ProductImage;

  factory ProductImage.fromJson(Map<String, dynamic> json) =>
      _$ProductImageFromJson(json);
}

@freezed
class ProductSeller extends HiveObject with _$ProductSeller {
  ProductSeller._();

  @HiveType(typeId: 4)
  factory ProductSeller({
    @HiveField(0) @JsonKey(name: 'pid') required String sellerPid,
    @HiveField(1) @JsonKey(name: 'first_name') required String firstName,
    @HiveField(2) @JsonKey(name: 'last_name') required String lastName,
    @HiveField(3) @JsonKey(name: 'joined_date') required String joinedDate,
    @HiveField(4) required String? location,
  }) = _ProductSeller;

  factory ProductSeller.fromJson(Map<String, dynamic> json) =>
      _$ProductSellerFromJson(json);
}
