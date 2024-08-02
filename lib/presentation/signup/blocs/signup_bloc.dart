import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:secondhand_ecommerce/data/datasource/signup_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  var signupRemoteDatasource = sl<SignupRemoteDatasource>();
  SignupBloc() : super(SignupInitial()) {
    on<RequestSignup>(mapRequestSignupToState);
  }

  void mapRequestSignupToState(RequestSignup event, emit) async {
    emit(RequestSignupLoading());
    try {
      final response = await signupRemoteDatasource.requestSignup(
        firstName: event.firstName,
        lastName: event.lastName,
        email: event.email,
        password: event.password,
      );
      emit(RequestSignupSuccess());
    } catch (e) {
      emit(RequestSignupFailure(message: e.toString()));
    }
  }
}
