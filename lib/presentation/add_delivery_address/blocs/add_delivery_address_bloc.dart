import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/address_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'add_delivery_address_event.dart';
part 'add_delivery_address_state.dart';

class AddDeliveryAddressBloc
    extends Bloc<AddDeliveryAddressEvent, AddDeliveryAddressState> {
  var addressRemoteDatasource = sl<AddressRemoteDatasource>();
  AddDeliveryAddressBloc() : super(AddDeliveryAddressInitial()) {
    on<SubmitDeliveryAddress>(mapSubmitDeliveryAddressToState);
  }

  void mapSubmitDeliveryAddressToState(
      SubmitDeliveryAddress event, emit) async {
    emit(SubmitDeliveryAddressLoading());
    try {
      final res = await addressRemoteDatasource.submit(
          name: event.name,
          phone: event.phone,
          email: event.email,
          city: event.city,
          postalCode: event.postalCode,
          address: event.address,
          notes: event.notes,
          latitude: event.latitude,
          longitude: event.longitude);

      if (res['status']) {
        emit(SubmitDeliveryAddressSuccess());
      } else {
        emit(SubmitDeliveryAddressFailure(message: res['message']));
      }
    } catch (e) {
      emit(SubmitDeliveryAddressFailure(message: e.toString()));
    }
  }
}
