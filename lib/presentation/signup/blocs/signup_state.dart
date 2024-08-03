part of 'signup_bloc.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {}

class RequestSignupLoading extends SignupState {}

class RequestSignupFailure extends SignupState {
  final String message;

  RequestSignupFailure({
    required this.message,
  });
}

class RequestSignupSuccess extends SignupState {}

class SignupRequestSigninLoading extends SignupState {}

class SignupRequestSigninFailure extends SignupState {
  final String message;

  SignupRequestSigninFailure({
    required this.message,
  });
}

class SignupRequestSigninSuccess extends SignupState {}
