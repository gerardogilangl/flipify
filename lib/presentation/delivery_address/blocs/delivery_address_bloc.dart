import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/address_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_models/delivery_address_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'delivery_address_event.dart';
part 'delivery_address_state.dart';

class DeliveryAddressBloc
    extends Bloc<DeliveryAddressEvent, DeliveryAddressState> {
  var addressRemoteDatasource = sl<AddressRemoteDatasource>();
  DeliveryAddressBloc() : super(DeliveryAddressInitial()) {
    on<FetchDeliveryAddress>(mapFetchDeliveryAdddressToState);
  }
  void mapFetchDeliveryAdddressToState(FetchDeliveryAddress event, emit) async {
    emit(FetchDeliveryAddressLoading());
    try {
      final response = await addressRemoteDatasource.fetchAddress();

      emit(FetchDeliveryAddressSuccess(
          data: DeliveryAddressModels.fromJson(response)));
    } catch (e) {
      emit(FetchDeliveryAddressFailure(message: e.toString()));
    }
  }
}
