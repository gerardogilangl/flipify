part of 'signin_bloc.dart';

class SigninEvent extends Equatable {
  const SigninEvent();

  @override
  List<Object> get props => [];
}

class RequestLogin extends SigninEvent {
  final String username;
  final String password;

  const RequestLogin({
    required this.password,
    required this.username,
  });

  @override
  List<Object> get props => [
        username,
        password,
      ];
}
