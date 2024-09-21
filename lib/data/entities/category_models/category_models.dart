import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_models.g.dart';
part 'category_models.freezed.dart';

@freezed
class CategoryModels with _$CategoryModels {
  factory CategoryModels({
    required List<CategoryData> result,
  }) = _CategoryModels;

  factory CategoryModels.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelsFromJson(json);
}

@freezed
class CategoryData with _$CategoryData {
  const factory CategoryData({
    required int id,
    required String name,
    required List<CategoryData>? child,
  }) = _CategoryData;

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);
}
