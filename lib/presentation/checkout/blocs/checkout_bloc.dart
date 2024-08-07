import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

part 'checkout_event.dart';
part 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  LocalDatasource localDatasource;
  CheckoutBloc({
    required this.localDatasource,
  }) : super(MeetupCheckoutInitial()) {
    on<LoadMeetupLocation>(mapLoadMeetupLocationToState);
    on<BackMeetupInitial>(mapBackMeetupInitialToState);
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
}
