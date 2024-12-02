import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/data/datasource/checkout_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/shipping_method_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/shipping_method_models/shipping_method_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'checkout_event.dart';
part 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  LocalDatasource localDatasource;
  var shippingMethodDatasource = sl<ShippingMethodDatasource>();
  var checkoutRemoteDatasouce = sl<CheckoutRemoteDatasource>();
  CheckoutBloc({
    required this.localDatasource,
  }) : super(MeetupCheckoutInitial()) {
    on<LoadMeetupLocation>(mapLoadMeetupLocationToState);
    on<BackMeetupInitial>(mapBackMeetupInitialToState);
    on<FetchCheckoutResources>(mapFetchCheckoutResourcesToState);
    on<PlaceOrder>(mapPlaceOrderToState);
  }

  void mapLoadMeetupLocationToState(LoadMeetupLocation event, emit) {
    emit(LoadMeetupLocationLoading());
    try {
      emit(LoadMeetupLocationSuccess());
    } catch (e) {
      emit(LoadMeetupLocationFailure(message: e.toString()));
    }
  }

  void mapBackMeetupInitialToState(BackMeetupInitial event, emit) {
    emit(MeetupCheckoutInitial());
  }

  void mapFetchCheckoutResourcesToState(
      FetchCheckoutResources event, emit) async {
    emit(FetchCheckoutResourcesLoading());
    try {
      final response = await shippingMethodDatasource.fetchShippingMethod();

      emit(FetchCheckoutResourcesSuccess(
          shippingMethod: ShippingMethodModels.fromJson(response)));
    } catch (e) {
      emit(FetchCheckoutResourcesFailure(message: e.toString()));
    }
  }

  void mapPlaceOrderToState(PlaceOrder event, emit) async {
    emit(PlaceOrderLoading());
    try {
      final response = await checkoutRemoteDatasouce.placeOrder(
        subtotal: event.subtotal,
        paymentMethod: event.paymentMethod,
        addressId: event.addressId,
        deliveryType: event.deliveryType,
        productId: event.productId,
        products: event.products,
      );

      if (response['status']) {
        emit(PlaceOrderSuccess(orderId: response['order_id']));
      } else {
        emit(PlaceOrderFailure(message: response['message']));
      }
    } catch (e) {
      emit(PlaceOrderFailure(message: e.toString()));
    }
  }
}
