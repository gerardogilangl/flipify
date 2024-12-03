import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_detail_models.g.dart';
part 'order_detail_models.freezed.dart';

@freezed
class OrderDetailModels with _$OrderDetailModels {
  factory OrderDetailModels({
    required bool status,
    required String message,
    required OrderDetailResult result,
  }) = _OrderDetailModels;

  factory OrderDetailModels.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailModelsFromJson(json);
}

@freezed
class OrderDetailResult with _$OrderDetailResult {
  factory OrderDetailResult({
    required OrderDetailData data,
    required List<OrderDetailProduct> product,
  }) = _OrderDetailResult;

  factory OrderDetailResult.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailResultFromJson(json);
}

@freezed
class OrderDetailData with _$OrderDetailData {
  factory OrderDetailData(
      {required String id,
      required String user_id,
      required String order_date,
      required String status,
      required String subtotal,
      required String payment_method,
      required String address_id,
      required String delivery_type,
      required String created_at,
      required String? updated_at}) = _OrderDetailData;

  factory OrderDetailData.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailDataFromJson(json);
}

@freezed
class OrderDetailProduct with _$OrderDetailProduct {
  factory OrderDetailProduct({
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
    required String shipping_id,
    required String from_address_id,
    required String to_address_id,
    required String status,
    required List<String> product_image,
  }) = _OrderDetailProduct;

  factory OrderDetailProduct.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailProductFromJson(json);
}
