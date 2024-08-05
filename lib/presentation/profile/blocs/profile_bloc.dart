import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  LocalDatasource localDatasource;
  ProfileBloc({
    required this.localDatasource,
  }) : super(ProfileInitial()) {
    on<FetchProfileResources>(mapFetchProfileResourcesToState);
  }

  void mapFetchProfileResourcesToState(FetchProfileResources event, emit) {
    emit(FetchProfileResourcesLoading());
    try {
      var login = null;
      if (!localDatasource.loginDataIsEmpty) {
        login = localDatasource.loginData;
      }

      emit(FetchProfileResourcesSuccess(login: login));
    } catch (e) {
      emit(FetchProfileResourcesFailure(message: e.toString()));
    }
  }
}
