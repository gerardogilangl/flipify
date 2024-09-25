part of 'wishlist_bloc.dart';

class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object> get props => [];
}

class WishlistInitial extends WishlistState {}

class FetchWishlistResourceLoading extends WishlistState {}

class FetchWishlistResourceFailure extends WishlistState {
  final String message;

  const FetchWishlistResourceFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchWishlistResourceSuccess extends WishlistState {
  final WishlistModels wishlist;

  const FetchWishlistResourceSuccess({
    required this.wishlist,
  });

  @override
  List<Object> get props => [wishlist];
}
