part of 'product_detail_bloc.dart';

class ProductDetailEvent extends Equatable {
  const ProductDetailEvent();

  @override
  List<Object> get props => [];
}

class OnChatSeller extends ProductDetailEvent {
  final String productId;

  const OnChatSeller({
    required this.productId,
  });

  @override
  List<Object> get props => [productId];
}

class FetchProductDetailResource extends ProductDetailEvent {}
