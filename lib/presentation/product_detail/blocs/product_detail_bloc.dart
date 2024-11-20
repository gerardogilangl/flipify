import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  LocalDatasource localDatasource;
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  ProductDetailBloc({
    required this.localDatasource,
  }) : super(ProductDetailInitial()) {
    on<FetchProductDetailResource>(mapFetchProductDetailResourceToState);

    on<OnChatSeller>(mapOnChatSellerToState);
  }

  void mapFetchProductDetailResourceToState(
      FetchProductDetailResource event, emit) {
    emit(FetchProductDetailResourceLoading());
    try {
      LoginModels? login;
      if (!localDatasource.loginDataIsEmpty) {
        login = localDatasource.loginData;
      }

      emit(FetchProductDetailResourceSuccess(loginModels: login));
    } catch (e) {
      emit(FetchProductDetailResourceFailure(message: e.toString()));
    }
  }

  void mapOnChatSellerToState(OnChatSeller event, emit) async {
    emit(OnChatSellerLoading());
    try {
      var productDetail = await productRemoteDatasource.fetchProductDetail(
          productId: event.productId, buyerId: null);
      if (!localDatasource.loginDataIsEmpty) {
        emit(OnChatSellerSuccess(
            productDetail: ProductDetailModels.fromJson(productDetail)));
      } else {
        emit(const OnChatSellerFailure(message: 'User unauthenticated'));
      }
    } catch (e) {
      emit(OnChatSellerFailure(message: e.toString()));
    }
  }
}
