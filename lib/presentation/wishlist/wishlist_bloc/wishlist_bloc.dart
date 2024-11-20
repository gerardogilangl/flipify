import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/data/entities/wishlist_models/wishlist_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  WishlistBloc() : super(WishlistInitial()) {
    on<FetchWishlistResource>(mapFetchWishlistResourceToState);
  }

  void mapFetchWishlistResourceToState(
      FetchWishlistResource event, emit) async {
    // emit(FetchWishlistResourceLoading());
    // try {
    final response = await productRemoteDatasource.fetchWishlist();

    emit(FetchWishlistResourceSuccess(
      wishlist: WishlistModels(
          data: response.map((e) => WishlistData.fromJson(e)).toList()),
    ));
    // } catch (e) {
    //   emit(FetchWishlistResourceFailure(message: e.toString()));
    // }
  }
}
