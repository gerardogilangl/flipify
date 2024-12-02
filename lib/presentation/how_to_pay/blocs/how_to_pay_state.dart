part of 'how_to_pay_bloc.dart';

class HowToPayState extends Equatable {
  const HowToPayState();

  @override
  List<Object> get props => [];
}

class HowToPayInitial extends HowToPayState {}

class FetchHtpResourcesLoading extends HowToPayState {}

class FetchHtpResourcesFailure extends HowToPayState {
  final String message;

  const FetchHtpResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchHtpResourcesSuccess extends HowToPayState {
  final OrderDetailModels orderDetail;

  const FetchHtpResourcesSuccess({required this.orderDetail});

  @override
  List<Object> get props => [orderDetail];
}
