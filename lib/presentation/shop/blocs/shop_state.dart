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
  final String location;
  final ProductModels products;

  const FetchShopResourcesSuccess({
    required this.login,
    required this.location,
    required this.products,
  });

  @override
  List<Object> get props => [
        products,
        location,
      ];
}

class AddWishlistLoading extends ShopState {}

class AddWishlistFailure extends ShopState {
  final String message;

  const AddWishlistFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class AddWishlistSuccess extends ShopState {}
