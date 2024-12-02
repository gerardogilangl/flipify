part of 'checkout_bloc.dart';

class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object> get props => [];
}

class FetchCheckoutResources extends CheckoutEvent {}

class LoadMeetupLocation extends CheckoutEvent {}

class BackMeetupInitial extends CheckoutEvent {}

class PlaceOrder extends CheckoutEvent {
  final int subtotal;
  final String paymentMethod;
  final String addressId;

  final String deliveryType;
  final String productId;
  final List<Map<String, dynamic>> products;

  const PlaceOrder({
    required this.subtotal,
    required this.paymentMethod,
    required this.addressId,
    required this.deliveryType,
    required this.productId,
    required this.products,
  });

  @override
  List<Object> get props => [
        subtotal,
        paymentMethod,
        addressId,
        deliveryType,
        productId,
        products,
      ];
}
