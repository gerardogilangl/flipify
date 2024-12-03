import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_models.g.dart';
part 'order_models.freezed.dart';

@freezed
class OrderModels with _$OrderModels {
  factory OrderModels({
    required bool status,
    required String message,
    required List<OrderResult> result,
  }) = _OrderModels;

  factory OrderModels.fromJson(Map<String, dynamic> json) =>
      _$OrderModelsFromJson(json);
}

@freezed
class OrderResult with _$OrderResult {
  factory OrderResult({
    required OrderData order,
    required List<OrderProduct> product,
  }) = _OrderResult;

  factory OrderResult.fromJson(Map<String, dynamic> json) =>
      _$OrderResultFromJson(json);
}

@freezed
class OrderData with _$OrderData {
  factory OrderData({
    required String id,
    required String user_id,
    required String order_date,
    required String status,
    required String subtotal,
    required String payment_method,
    required String address_id,
    required String delivery_type,
    required String created_at,
    required String? updated_at,
  }) = _OrderData;

  factory OrderData.fromJson(Map<String, dynamic> json) =>
      _$OrderDataFromJson(json);
}

@freezed
class OrderProduct with _$OrderProduct {
  factory OrderProduct({
    required String id,
    required String product_id,
    required String order_shipping_id,
    required int qty,
    required String price,
    required int total,
    required String created_at,
    required String? updated_at,
    required String order_id,
    required String seller_id,
    required String title,
    required String description,
    required String width,
    required String length,
    required String height,
    required String weight,
    required int sku,
    required String? deleted_at,
    required String user_id,
    required String category_id,
    required String condition_id,
    required String brand_id,
    required String material_id,
    required List<String> product_image,
  }) = _OrderProduct;

  factory OrderProduct.fromJson(Map<String, dynamic> json) =>
      _$OrderProductFromJson(json);
}
