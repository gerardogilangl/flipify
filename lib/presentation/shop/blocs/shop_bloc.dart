import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'shop_event.dart';
part 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  ShopBloc() : super(ShopInitial()) {
    on<FetchShopResources>(mapFetchShopResourcesToState);
  }

  void mapFetchShopResourcesToState(FetchShopResources event, emit) async {
    emit(FetchShopResourcesLoading());
    try {
      final response = await productRemoteDatasource.fetchProducts();
      print(response);
    } catch (e) {
      emit(FetchShopResourcesFailure(message: e.toString()));
    }
  }
}
