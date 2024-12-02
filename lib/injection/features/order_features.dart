import 'package:secondhand_ecommerce/data/datasource/checkout_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initOrderFeatures() {
  sl.registerLazySingleton<CheckoutRemoteDatasource>(
      () => CheckoutRemoteDatasourceImpl());
}
