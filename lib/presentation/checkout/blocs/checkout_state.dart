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
