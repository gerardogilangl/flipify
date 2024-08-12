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

class OnChatSellerSuccess extends ProductDetailState {}
