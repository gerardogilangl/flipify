import 'package:freezed_annotation/freezed_annotation.dart';
part 'shipping_method_models.g.dart';
part 'shipping_method_models.freezed.dart';

@freezed
class ShippingMethodModels with _$ShippingMethodModels {
  factory ShippingMethodModels({
    required bool status,
    required String message,
    required List<ShippingMethodData> result,
  }) = _ShippingMethodModels;

  factory ShippingMethodModels.fromJson(Map<String, dynamic> json) =>
      _$ShippingMethodModelsFromJson(json);
}

@freezed
class ShippingMethodData with _$ShippingMethodData {
  factory ShippingMethodData({
    required String id,
    required String name,
    required String code,
    required String image,
    required String created_at,
    required String? updated_at,
  }) = _ShippingMethodData;

  factory ShippingMethodData.fromJson(Map<String, dynamic> json) =>
      _$ShippingMethodDataFromJson(json);
}
