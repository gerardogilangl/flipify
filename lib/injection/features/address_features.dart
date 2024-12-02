import 'package:secondhand_ecommerce/data/datasource/address_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initAddressFeatures() async {
  sl.registerLazySingleton<AddressRemoteDatasource>(
      () => AddressRemoteDatasourceImpl());
}
