import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

// import 'package:geocoding/geocoding.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/user_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'shop_event.dart';
part 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  LocalDatasource localDatasource;
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  var userRemoteDatasource = sl<UserRemoteDatasource>();
  var messageRemoteDatasource = sl<MessageDatasource>();
  ShopBloc({
    required this.localDatasource,
  }) : super(ShopInitial()) {
    on<FetchShopResources>(mapFetchShopResourcesToState);

    on<AddWishlist>(mapAddWishlistToState);
  }

  void mapFetchShopResourcesToState(FetchShopResources event, emit) async {
    print('kesini');
    emit(FetchShopResourcesLoading());
    try {
      var location = '-';
      if (await Permission.location.isDenied) {
        var request = await Permission.location.request();

        if (request.isGranted) {
          var currentLocation = await Geolocator.getCurrentPosition();
          var data = await placemarkFromCoordinates(
                  currentLocation.latitude, currentLocation.longitude)
              .catchError((e) {});
          location = '${data.first.locality}, ${data.first.country}';

          await userRemoteDatasource.updateLocation(
            location: data.first.locality ?? '',
            latitude: currentLocation.latitude.toString(),
            longitude: currentLocation.longitude.toString(),
          );
        }
      } else {
        var currentLocation = await Geolocator.getCurrentPosition();
        var data = await placemarkFromCoordinates(
                currentLocation.latitude, currentLocation.longitude)
            .catchError((e) {});

        location = '${data.first.locality}, ${data.first.country}';
        await userRemoteDatasource.updateLocation(
          location: data.first.locality ?? '',
          latitude: currentLocation.latitude.toString(),
          longitude: currentLocation.longitude.toString(),
        );
      }

      final response = await productRemoteDatasource.fetchProducts(
        condition: event.selectedCondition,
      );

      final login =
          !localDatasource.loginDataIsEmpty ? localDatasource.loginData : null;

      emit(FetchShopResourcesSuccess(
          login: login,
          location: location,
          products: ProductModels(
              products:
                  response.map((e) => ProductData.fromJson(e)).toList())));
    } catch (e) {
      emit(FetchShopResourcesFailure(message: e.toString()));
    }
  }

  void mapAddWishlistToState(AddWishlist event, emit) async {
    // emit(AddWishlistLoading());
    try {
      final response =
          await productRemoteDatasource.wishlistNew(productId: event.id);
      final login =
          !localDatasource.loginDataIsEmpty ? localDatasource.loginData : null;
      if (response['status']) {
        emit(AddWishlistSuccess());
        emit(FetchShopResourcesSuccess(
            login: login, location: event.location, products: event.products));
      } else {
        emit(AddWishlistFailure(message: response['message']));
        emit(FetchShopResourcesSuccess(
            login: login, location: event.location, products: event.products));
      }
    } catch (e) {
      emit(AddWishlistFailure(message: e.toString()));
    }
  }
}
