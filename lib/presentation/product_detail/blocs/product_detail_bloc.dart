import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  LocalDatasource localDatasource;
  ProductDetailBloc({
    required this.localDatasource,
  }) : super(ProductDetailInitial()) {
    on<OnChatSeller>(mapOnChatSellerToState);
  }

  void mapOnChatSellerToState(OnChatSeller event, emit) {
    emit(OnChatSellerLoading());
    try {
      if (!localDatasource.loginDataIsEmpty) {
        emit(OnChatSellerSuccess());
      } else {
        emit(const OnChatSellerFailure(message: 'User unauthenticated'));
      }
    } catch (e) {
      emit(OnChatSellerFailure(message: e.toString()));
    }
  }
}
