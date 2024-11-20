// ignore_for_file: non_constant_identifier_names

import 'package:freezed_annotation/freezed_annotation.dart';

part 'offering_models.g.dart';
part 'offering_models.freezed.dart';

@freezed
class OfferingModels with _$OfferingModels {
  factory OfferingModels({
    required bool status,
    required String message,
    required List<OfferingData>? result,
  }) = _OfferingModels;

  factory OfferingModels.fromJson(Map<String, dynamic> json) =>
      _$OfferingModelsFromJson(json);
}

@freezed
class OfferingData with _$OfferingData {
  factory OfferingData({
    required String id,
    required String chat_id,
    required int value,
    required String buyer_id,
    required int status,
    required String product_id,
    required String created_at,
  }) = _OfferingData;

  factory OfferingData.fromJson(Map<String, dynamic> json) =>
      _$OfferingDataFromJson(json);
}
