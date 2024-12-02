part of 'add_delivery_address_bloc.dart';

class AddDeliveryAddressState extends Equatable {
  const AddDeliveryAddressState();

  @override
  List<Object> get props => [];
}

class AddDeliveryAddressInitial extends AddDeliveryAddressState {}

class SubmitDeliveryAddressLoading extends AddDeliveryAddressState {}

class SubmitDeliveryAddressFailure extends AddDeliveryAddressState {
  final String message;

  const SubmitDeliveryAddressFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class SubmitDeliveryAddressSuccess extends AddDeliveryAddressState {}
