part of 'checkout_bloc.dart';

class CheckoutState extends Equatable {
  const CheckoutState();

  @override
  List<Object> get props => [];
}

class MeetupCheckoutInitial extends CheckoutState {}

class LoadMeetupLocationLoading extends CheckoutState {}

class LoadMeetupLocationFailure extends CheckoutState {
  final String message;

  const LoadMeetupLocationFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class LoadMeetupLocationSuccess extends CheckoutState {}

class FetchCheckoutResourcesLoading extends CheckoutState {}

class FetchCheckoutResourcesFailure extends CheckoutState {
  final String message;

  const FetchCheckoutResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchCheckoutResourcesSuccess extends CheckoutState {
  final ShippingMethodModels shippingMethod;

  const FetchCheckoutResourcesSuccess({
    required this.shippingMethod,
  });

  @override
  List<Object> get props => [shippingMethod];
}

class PlaceOrderLoading extends CheckoutState {}

class PlaceOrderFailure extends CheckoutState {
  final String message;

  const PlaceOrderFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class PlaceOrderSuccess extends CheckoutState {
  final String orderId;

  const PlaceOrderSuccess({required this.orderId});

  @override
  List<Object> get props => [orderId];
}
