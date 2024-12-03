import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/seller_order_models/seller_order_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'new_order_event.dart';
part 'new_order_state.dart';

class NewOrderBloc extends Bloc<NewOrderEvent, NewOrderState> {
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  NewOrderBloc() : super(NewOrderInitial()) {
    on<FetchNewOrderResources>(mapFetchNewOrderResourcesToState);
  }

  void mapFetchNewOrderResourcesToState(
      FetchNewOrderResources event, emit) async {
    emit(FetchNewOrderResourcesLoading());
    try {
      final response = await productRemoteDatasource.fetchOrderSeller();

      emit(FetchNewOrderResourcesSuccess(
          sellerOrder: SellerOrderModels.fromJson(response)));
    } catch (e) {
      emit(FetchNewOrderResourcesFailure(message: e.toString()));
    }
  }
}
