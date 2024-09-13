import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  LocalDatasource localDatasource;
  SettingBloc({
    required this.localDatasource,
  }) : super(SettingInitial()) {
    on<SignoutUser>(mapSignoutUserToState);

    on<FetchSettingResource>(mapFetchSettingResourceToState);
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

  void mapFetchSettingResourceToState(FetchSettingResource event, emit) async {
    emit(FetchSettingResourceLoading());
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();

      final locale = sharedPreferences.getString('locale');
      emit(FetchSettingResourceSuccess(locale: locale ?? 'en'));
    } catch (e) {
      emit(FetchSettingResourceFailure(message: e.toString()));
    }
  }
}
