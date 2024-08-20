import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

// import 'package:geocoding/geocoding.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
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
    // try {
    var location = '-';
    if (await Permission.location.isDenied) {
      var request = await Permission.location.request();

      if (request.isGranted) {
        var currentLocation = await Geolocator.getCurrentPosition();
        var data = await placemarkFromCoordinates(
                currentLocation.latitude, currentLocation.longitude)
            .catchError((e) {});
        location = '${data.first.locality}, ${data.first.country}';
      }
    } else {
      var currentLocation = await Geolocator.getCurrentPosition();
      var data = await placemarkFromCoordinates(
              currentLocation.latitude, currentLocation.longitude)
          .catchError((e) {});
      location = '${data.first.locality}, ${data.first.country}';
    }

    final response = await productRemoteDatasource.fetchProducts();
    print(response);
    final login =
        !localDatasource.loginDataIsEmpty ? localDatasource.loginData : null;

    emit(FetchShopResourcesSuccess(
        login: login,
        location: location,
        products: ProductModels(
            products: response.map((e) => ProductData.fromJson(e)).toList())));
    // } catch (e) {
    //   emit(FetchShopResourcesFailure(message: e.toString()));
    // }
  }
}
