import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'product_models.g.dart';
part 'product_models.freezed.dart';

@freezed
class ProductModels extends HiveObject with _$ProductModels {
  ProductModels._();

  @HiveType(typeId: 1)
  factory ProductModels({
    @HiveField(0) required bool status,
    @HiveField(1) required String message,
    @HiveField(2) required List<ProductData> result,
  }) = _ProductModels;

  factory ProductModels.fromJson(Map<String, dynamic> json) =>
      _$ProductModelsFromJson(json);
}

@freezed
class ProductData extends HiveObject with _$ProductData {
  ProductData._();

  @HiveType(typeId: 2)
  factory ProductData({
    @HiveField(0) required String id,
    @HiveField(1) @JsonKey(name: 'category_id') required String categoryId,
    @HiveField(2) required String title,
    @HiveField(3) required String description,
    @HiveField(4) required String price,
    @HiveField(5) @JsonKey(name: 'width') required String? width,
    @HiveField(6) @JsonKey(name: 'height') required String? height,
    @HiveField(7) @JsonKey(name: 'length') required String? length,
    @HiveField(8) @JsonKey(name: 'weight') required String? weight,
    @HiveField(9) @JsonKey(name: 'brand_id') required String? brandId,
    @HiveField(10) @JsonKey(name: 'material_id') required String? materialId,
    @HiveField(12) required int? sku,
    @HiveField(13) @JsonKey(name: 'created_at') required String? createdAt,
    @HiveField(14) @JsonKey(name: 'deleted_at') required String? deletedAt,
    @HiveField(15) @JsonKey(name: 'updated_at') required String? updatedAt,
    @HiveField(16) @JsonKey(name: 'condition_id') required String conditionId,
    @HiveField(17) @JsonKey(name: 'image') required List<String?> image,
    @HiveField(18) @JsonKey(name: 'user_id') required String userId,
    @HiveField(19)
    @JsonKey(name: 'category_name')
    required String? categoryName,
    @HiveField(20)
    @JsonKey(name: 'condition_name')
    required String? conditionName,
    @HiveField(21)
    @JsonKey(name: 'condition_code')
    required String? conditionCode,
    @HiveField(22)
    @JsonKey(name: 'seller_firstname')
    required String? sellerFirstName,
    @HiveField(23)
    @JsonKey(name: 'seller_lastname')
    required String? sellerLastName,
    @HiveField(24)
    @JsonKey(name: 'seller_joindate')
    required String? sellerJoindate,
    @HiveField(25) @JsonKey(name: 'brand_name') required String? brandName,
    @HiveField(26)
    @JsonKey(name: 'material_name')
    required String? materialName,
  }) = _ProductData;

  factory ProductData.fromJson(Map<String, dynamic> json) =>
      _$ProductDataFromJson(json);
}
