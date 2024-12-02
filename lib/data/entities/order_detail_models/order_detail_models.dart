import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_detail_models.g.dart';
part 'order_detail_models.freezed.dart';

@freezed
class OrderDetailModels with _$OrderDetailModels {
  factory OrderDetailModels({
    required bool status,
    required String message,
    required OrderDetailData result,
  }) = _OrderDetailModels;

  factory OrderDetailModels.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailModelsFromJson(json);
}

@freezed
class OrderDetailData with _$OrderDetailData {
  factory OrderDetailData({
    required String id,
    required String user_id,
    required String order_date,
    required String status,
    required String subtotal,
    required String payment_method,
    required String address_id,
    required String shipping_id,
    required String delivery_type,
    required String created_at,
    required String? updated_at,
    required String product_id,
    required String title,
    required String description,
    required String price,
    required String? width,
    required String? length,
    required String? height,
    required String? weight,
    required int sku,
    required String? deleted_at,
    required String category_id,
    required String condition_id,
    required String brand_id,
    required String material_id,
    required List<String> product_image,
  }) = _OrderDetailData;

  factory OrderDetailData.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailDataFromJson(json);
}
