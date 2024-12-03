part of 'new_order_bloc.dart';

class NewOrderState extends Equatable {
  const NewOrderState();

  @override
  List<Object> get props => [];
}

class NewOrderInitial extends NewOrderState {}

class FetchNewOrderResourcesLoading extends NewOrderState {}

class FetchNewOrderResourcesFailure extends NewOrderState {
  final String message;

  const FetchNewOrderResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchNewOrderResourcesSuccess extends NewOrderState {
  final SellerOrderModels sellerOrder;

  const FetchNewOrderResourcesSuccess({
    required this.sellerOrder,
  });

  @override
  List<Object> get props => [];
}
