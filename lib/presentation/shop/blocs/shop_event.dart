part of 'shop_bloc.dart';

class ShopEvent extends Equatable {
  const ShopEvent();

  @override
  List<Object> get props => [];
}

class FetchShopResources extends ShopEvent {
  final String selectedCondition;

  const FetchShopResources({
    required this.selectedCondition,
  });

  @override
  List<Object> get props => [selectedCondition];
}

class AddWishlist extends ShopEvent {
  final String id;
  final String location;
  final ProductModels products;

  const AddWishlist({
    required this.location,
    required this.products,
    required this.id,
  });

  @override
  List<Object> get props => [id];
}
