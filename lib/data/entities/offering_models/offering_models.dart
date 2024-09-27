// ignore_for_file: non_constant_identifier_names

import 'package:freezed_annotation/freezed_annotation.dart';

part 'offering_models.g.dart';
part 'offering_models.freezed.dart';

@freezed
class OfferingModels with _$OfferingModels {
  factory OfferingModels({
    required int id,
    required String offer_price,
    required String status,
    required String firebase_id,
    required int product_id,
  }) = _OfferingModels;

  factory OfferingModels.fromJson(Map<String, dynamic> json) =>
      _$OfferingModelsFromJson(json);
}
