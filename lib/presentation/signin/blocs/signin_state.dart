part of 'signin_bloc.dart';

class SigninState extends Equatable {
  const SigninState();

  @override
  List<Object> get props => [];
}

class SigninInitial extends SigninState {}

class RequestLoginLoading extends SigninState {}

class RequestLoginFailure extends SigninState {
  final String message;

  const RequestLoginFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class RequestLoginSuccess extends SigninState {}
