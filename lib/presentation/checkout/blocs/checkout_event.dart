part of 'checkout_bloc.dart';

class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object> get props => [];
}

class LoadMeetupLocation extends CheckoutEvent {}

class BackMeetupInitial extends CheckoutEvent {}
