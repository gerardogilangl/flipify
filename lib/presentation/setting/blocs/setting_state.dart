part of 'setting_bloc.dart';

class SettingState extends Equatable {
  const SettingState();

  @override
  List<Object> get props => [];
}

class SettingInitial extends SettingState {}

class SignoutUserLoading extends SettingState {}

class SignoutUserFailure extends SettingState {
  final String message;

  const SignoutUserFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class SignoutUserSuccess extends SettingState {}

class FetchSettingResourceLoading extends SettingState {}

class FetchSettingResourceFailure extends SettingState {
  final String message;

  const FetchSettingResourceFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchSettingResourceSuccess extends SettingState {
  final String locale;

  const FetchSettingResourceSuccess({required this.locale});

  @override
  List<Object> get props => [locale];
}
