import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'material_models.g.dart';
part 'material_models.freezed.dart';

@freezed
class MaterialModels with _$MaterialModels {
  factory MaterialModels({
    required bool status,
    required String message,
    required List<MaterialData> result,
  }) = _MaterialModels;

  factory MaterialModels.fromJson(Map<String, dynamic> json) =>
      _$MaterialModelsFromJson(json);
}

@freezed
class MaterialData with _$MaterialData {
  const factory MaterialData({
    required String id,
    required String name,
    required String code,
  }) = _MaterialData;

  factory MaterialData.fromJson(Map<String, dynamic> json) =>
      _$MaterialDataFromJson(json);
}
