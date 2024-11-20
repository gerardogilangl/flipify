import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProductRemoteDatasource productRemoteDatasource =
      sl<ProductRemoteDatasource>();
  LocalDatasource localDatasource;
  ProfileBloc({
    required this.localDatasource,
  }) : super(ProfileInitial()) {
    on<FetchProfileResources>(mapFetchProfileResourcesToState);
  }

  void mapFetchProfileResourcesToState(
      FetchProfileResources event, emit) async {
    emit(FetchProfileResourcesLoading());
    try {
      var login = null;
      ProductModels? products;

      if (!localDatasource.loginDataIsEmpty) {
        login = localDatasource.loginData;
        var productResponse =
            await productRemoteDatasource.fetchProducts(condition: 't');
        products = ProductModels.fromJson(productResponse);
      }

      emit(FetchProfileResourcesSuccess(login: login, products: products));
    } catch (e) {
      emit(FetchProfileResourcesFailure(message: e.toString()));
    }
  }
}
