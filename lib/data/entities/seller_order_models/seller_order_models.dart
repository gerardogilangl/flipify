import 'package:freezed_annotation/freezed_annotation.dart';

part 'seller_order_models.g.dart';
part 'seller_order_models.freezed.dart';

@freezed
class SellerOrderModels with _$SellerOrderModels {
  factory SellerOrderModels({
    required bool status,
    required String message,
    required List<SellerOrderResult> result,
  }) = _SellerOrderModels;

  factory SellerOrderModels.fromJson(Map<String, dynamic> json) =>
      _$SellerOrderModelsFromJson(json);
}

@freezed
class SellerOrderResult with _$SellerOrderResult {
  factory SellerOrderResult({
    required SellerOrderUser buyer,
    required SellerOrderData order,
  }) = _SellerOrderResult;

  factory SellerOrderResult.fromJson(Map<String, dynamic> json) =>
      _$SellerOrderResultFromJson(json);
}

@freezed
class SellerOrderUser with _$SellerOrderUser {
  factory SellerOrderUser({
    required String username,
    required String email,
    required String first_name,
    required String last_name,
    required String profile_picture,
    required bool is_verified,
    required String created_at,
    required String id,
  }) = _SellerOrderUser;

  factory SellerOrderUser.fromJson(Map<String, dynamic> json) =>
      _$SellerOrderUserFromJson(json);
}

@freezed
class SellerOrderData with _$SellerOrderData {
  factory SellerOrderData({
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
    required String order_date,
    required String status,
    required String subtotal,
    required String payment_method,
    required String address_id,
    required String delivery_type,
    required List<String> product_image,
  }) = _SellerOrderData;

  factory SellerOrderData.fromJson(Map<String, dynamic> json) =>
      _$SellerOrderDataFromJson(json);
}
