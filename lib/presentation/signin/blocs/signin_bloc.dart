import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/signin_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'signin_event.dart';
part 'signin_state.dart';

class SigninBloc extends Bloc<SigninEvent, SigninState> {
  LocalDatasource localDatasource;
  var signinRemoteDatasource = sl<SigninRemoteDatasource>();
  SigninBloc({
    required this.localDatasource,
  }) : super(SigninInitial()) {
    on<RequestLogin>(mapRequestLoginToState);
  }

  void mapRequestLoginToState(RequestLogin event, emit) async {
    emit(RequestLoginLoading());
    // try {
    final response = await signinRemoteDatasource.requestLogin(
        email: event.username, password: event.password);

    if (response['status'] == true) {
      var parse = LoginModels.fromJson(response);

      localDatasource.insertLoginData(LoginModels.fromJson(response));
      emit(RequestLoginSuccess());
    } else {
      emit(RequestLoginFailure(message: response['message'].toString()));
    }
    // } catch (e) {
    //   emit(RequestLoginFailure(message: e.toString()));
    // }
  }
}
