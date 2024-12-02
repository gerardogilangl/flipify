part of 'how_to_pay_bloc.dart';

class HowToPayEvent extends Equatable {
  const HowToPayEvent();

  @override
  List<Object> get props => [];
}

class FetchHtpResources extends HowToPayEvent {
  final String orderId;

  const FetchHtpResources({
    required this.orderId,
  });

  @override
  List<Object> get props => [
        orderId,
      ];
}
