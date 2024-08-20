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
  factory ProductData({
    @HiveField(0) required int id,
    @HiveField(1) required String category,
    @HiveField(2) required String title,
    @HiveField(3) required String description,
    @HiveField(4) required String price,
    @HiveField(5) @JsonKey(name: 'dimension_width') required num dimensionWidth,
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
    @HiveField(15) @JsonKey(name: 'created_at') required String createdAt,
  }) = _ProductData;

  factory ProductData.fromJson(Map<String, dynamic> json) =>
      _$ProductDataFromJson(json);
}
