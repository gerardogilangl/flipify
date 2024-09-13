part of 'setting_bloc.dart';

class SettingEvent extends Equatable {
  const SettingEvent();

  @override
  List<Object> get props => [];
}

class SignoutUser extends SettingEvent {}

class FetchSettingResource extends SettingEvent {}
