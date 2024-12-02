import 'package:freezed_annotation/freezed_annotation.dart';
part 'delivery_address_models.g.dart';
part 'delivery_address_models.freezed.dart';

@freezed
class DeliveryAddressModels with _$DeliveryAddressModels {
  factory DeliveryAddressModels({
    required bool status,
    required String message,
    required List<DeliveryAddressData> result,
  }) = _DeliveryAddressModels;

  factory DeliveryAddressModels.fromJson(Map<String, dynamic> json) =>
      _$DeliveryAddressModelsFromJson(json);
}

@freezed
class DeliveryAddressData with _$DeliveryAddressData {
  factory DeliveryAddressData({
    required String id,
    required String name,
    required String phone,
    required String email,
    required String city,
    required String? postal_code,
    required String? address,
    required String? notes,
    required String user_id,
    required bool is_primary,
    required String? latitude,
    required String? longitude,
    required String? created_at,
    required String? updated_at,
    required String? deleted_at,
  }) = _DeliveryAddressData;

  factory DeliveryAddressData.fromJson(Map<String, dynamic> json) =>
      _$DeliveryAddressDataFromJson(json);
}
