part of 'profile_bloc.dart';

class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

class ProfileInitial extends ProfileState {}

class FetchProfileResourcesLoading extends ProfileState {}

class FetchProfileResourcesSuccess extends ProfileState {
  final LoginModels? login;
  final ProductModels? products;

  const FetchProfileResourcesSuccess({
    required this.login,
    required this.products,
  });

  @override
  List<Object> get props => [];
}

class FetchProfileResourcesFailure extends ProfileState {
  final String message;

  const FetchProfileResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
