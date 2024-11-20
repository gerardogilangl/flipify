import 'package:freezed_annotation/freezed_annotation.dart';
part 'condition_models.g.dart';
part 'condition_models.freezed.dart';

@freezed
class ConditionModels with _$ConditionModels {
  factory ConditionModels({
    required bool status,
    required String message,
    required List<ConditionData> result,
  }) = _ConditionModels;

  factory ConditionModels.fromJson(Map<String, dynamic> json) =>
      _$ConditionModelsFromJson(json);
}

@freezed
class ConditionData with _$ConditionData {
  factory ConditionData({
    required String id,
    required String title,
    required String code,
  }) = _ConditionData;

  factory ConditionData.fromJson(Map<String, dynamic> json) =>
      _$ConditionDataFromJson(json);
}
