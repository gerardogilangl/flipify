part of 'add_delivery_address_bloc.dart';

class AddDeliveryAddressEvent extends Equatable {
  const AddDeliveryAddressEvent();

  @override
  List<Object> get props => [];
}

class SubmitDeliveryAddress extends AddDeliveryAddressEvent {
  final String name;
  final String phone;
  final String email;
  final String city;
  final String postalCode;
  final String address;
  final String notes;
  final String? latitude;
  final String? longitude;

  const SubmitDeliveryAddress({
    required this.name,
    required this.phone,
    required this.email,
    required this.city,
    required this.postalCode,
    required this.address,
    required this.notes,
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object> get props => [
        name,
        phone,
        email,
        city,
        postalCode,
        address,
        notes,
      ];
}
