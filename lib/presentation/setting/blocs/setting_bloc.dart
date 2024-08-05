import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  LocalDatasource localDatasource;
  SettingBloc({
    required this.localDatasource,
  }) : super(SettingInitial()) {
    on<SignoutUser>(mapSignoutUserToState);
  }

  void mapSignoutUserToState(SignoutUser event, emit) async {
    emit(SignoutUserLoading());
    try {
      localDatasource.deleteLoginData();
      emit(SignoutUserSuccess());
    } catch (e) {
      emit(SignoutUserFailure(message: e.toString()));
    }
  }
}
