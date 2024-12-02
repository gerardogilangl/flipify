import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/checkout_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/order_detail_models/order_detail_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'how_to_pay_event.dart';
part 'how_to_pay_state.dart';

class HowToPayBloc extends Bloc<HowToPayEvent, HowToPayState> {
  var checkoutRemoteDatasource = sl<CheckoutRemoteDatasource>();
  HowToPayBloc() : super(HowToPayInitial()) {
    on<FetchHtpResources>(mapFetchHtpResourcesToState);
  }

  void mapFetchHtpResourcesToState(FetchHtpResources event, emit) async {
    // emit(FetchHtpResourcesLoading());
    // try {
    final response =
        await checkoutRemoteDatasource.fetchDetail(orderId: event.orderId);

    emit(FetchHtpResourcesSuccess(
        orderDetail: OrderDetailModels.fromJson(response)));
    // } catch (e) {
    //   emit(FetchHtpResourcesFailure(message: e.toString()));
    // }
  }
}
