part of 'product_detail_bloc.dart';

class ProductDetailState extends Equatable {
  const ProductDetailState();

  @override
  List<Object> get props => [];
}

class ProductDetailInitial extends ProductDetailState {}

class OnChatSellerLoading extends ProductDetailState {}

class OnChatSellerFailure extends ProductDetailState {
  final String message;

  const OnChatSellerFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class OnChatSellerSuccess extends ProductDetailState {
  final ProductDetailModels productDetail;

  const OnChatSellerSuccess({
    required this.productDetail,
  });

  @override
  List<Object> get props => [productDetail];
}

class FetchProductDetailResourceLoading extends ProductDetailState {}

class FetchProductDetailResourceFailure extends ProductDetailState {
  final String message;

  const FetchProductDetailResourceFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchProductDetailResourceSuccess extends ProductDetailState {
  final LoginModels? loginModels;

  const FetchProductDetailResourceSuccess({
    this.loginModels,
  });

  @override
  List<Object> get props => [];
}
