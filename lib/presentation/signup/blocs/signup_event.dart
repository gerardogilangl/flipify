part of 'signup_bloc.dart';

@immutable
sealed class SignupEvent {}

class RequestSignup extends SignupEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String password;

  RequestSignup({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
  });
}

class SignupRequestSignin extends SignupEvent {
  final String email;
  final String password;

  SignupRequestSignin({
    required this.email,
    required this.password,
  });
}
