import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/signin_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/signup_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  var signupRemoteDatasource = sl<SignupRemoteDatasource>();
  var signinRemoteDatasource = sl<SigninRemoteDatasource>();
  LocalDatasource localDatasource;
  SignupBloc({
    required this.localDatasource,
  }) : super(SignupInitial()) {
    on<RequestSignup>(mapRequestSignupToState);

    on<SignupRequestSignin>(mapSignupRequestSigninToState);
  }

  void mapRequestSignupToState(RequestSignup event, emit) async {
    emit(RequestSignupLoading());
    try {
      await signupRemoteDatasource.requestSignup(
        firstName: event.firstName,
        lastName: event.lastName,
        email: event.email,
        password: event.password,
      );
      emit(RequestSignupSuccess());
      add(SignupRequestSignin(email: event.email, password: event.password));
    } catch (e) {
      emit(RequestSignupFailure(message: e.toString()));
    }
  }

  void mapSignupRequestSigninToState(SignupRequestSignin event, emit) async {
    emit(SignupRequestSigninLoading());
    try {
      // final verify = await signinRemoteDatasource.verifyUser(token: event.)
      final response = await signinRemoteDatasource.requestLogin(
        email: event.email,
        password: event.password,
      );

      print(response);

      var responseLogin = LoginModels.fromJson(response);
      localDatasource.insertLoginData(responseLogin);

      emit(SignupRequestSigninSuccess());
    } catch (e) {
      emit(SignupRequestSigninFailure(message: e.toString()));
    }
  }
}
