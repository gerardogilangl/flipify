import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/checkout_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/order_models/order_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'my_order_event.dart';
part 'my_order_state.dart';

class MyOrderBloc extends Bloc<MyOrderEvent, MyOrderState> {
  var checkoutRemoteDatasource = sl<CheckoutRemoteDatasource>();
  MyOrderBloc() : super(MyOrderInitial()) {
    on<FetchMyOrderResources>(mapFetchMyOrderResourcesToState);
  }

  void mapFetchMyOrderResourcesToState(
      FetchMyOrderResources event, emit) async {
    // emit(FetchMyOrderResourcesLoading());
    // try {
    final response = await checkoutRemoteDatasource.fetchMyOrder();

    emit(FetchMyOrderResourcesSuccess(order: OrderModels.fromJson(response)));
    // } catch (e) {
    //   emit(FetchMyOrderResourcesFailure(message: e.toString()));
    // }
  }
}
