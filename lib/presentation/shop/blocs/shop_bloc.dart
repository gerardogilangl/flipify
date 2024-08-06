import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'shop_event.dart';
part 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  LocalDatasource localDatasource;
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  ShopBloc({
    required this.localDatasource,
  }) : super(ShopInitial()) {
    on<FetchShopResources>(mapFetchShopResourcesToState);
  }

  void mapFetchShopResourcesToState(FetchShopResources event, emit) async {
    emit(FetchShopResourcesLoading());
    try {
      final response = await productRemoteDatasource.fetchProducts();
      final login =
          !localDatasource.loginDataIsEmpty ? localDatasource.loginData : null;
      print(response);
      emit(FetchShopResourcesSuccess(login: login));
    } catch (e) {
      emit(FetchShopResourcesFailure(message: e.toString()));
    }
  }
}
