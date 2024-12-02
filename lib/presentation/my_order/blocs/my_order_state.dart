part of 'my_order_bloc.dart';

class MyOrderState extends Equatable {
  const MyOrderState();

  @override
  List<Object> get props => [];
}

class MyOrderInitial extends MyOrderState {}

class FetchMyOrderResourcesLoading extends MyOrderState {}

class FetchMyOrderResourcesFailure extends MyOrderState {
  final String message;

  const FetchMyOrderResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchMyOrderResourcesSuccess extends MyOrderState {
  final OrderModels order;

  const FetchMyOrderResourcesSuccess({
    required this.order,
  });

  @override
  List<Object> get props => [order];
}
