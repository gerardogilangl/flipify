part of 'delivery_address_bloc.dart';

class DeliveryAddressState extends Equatable {
  const DeliveryAddressState();

  @override
  List<Object> get props => [];
}

class DeliveryAddressInitial extends DeliveryAddressState {}

class FetchDeliveryAddressLoading extends DeliveryAddressState {}

class FetchDeliveryAddressFailure extends DeliveryAddressState {
  final String message;

  const FetchDeliveryAddressFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchDeliveryAddressSuccess extends DeliveryAddressState {
  final DeliveryAddressModels data;

  const FetchDeliveryAddressSuccess({
    required this.data,
  });

  @override
  List<Object> get props => [data];
}
