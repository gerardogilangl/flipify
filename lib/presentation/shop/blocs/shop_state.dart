part of 'shop_bloc.dart';

class ShopState extends Equatable {
  const ShopState();

  @override
  List<Object> get props => [];
}

class ShopInitial extends ShopState {}

class FetchShopResourcesLoading extends ShopState {}

class FetchShopResourcesFailure extends ShopState {
  final String message;

  const FetchShopResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchShopResourcesSuccess extends ShopState {
  final LoginModels? login;

  const FetchShopResourcesSuccess({
    required this.login,
  });

  @override
  List<Object> get props => [];
}
