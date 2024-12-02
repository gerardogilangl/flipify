import 'package:secondhand_ecommerce/data/datasource/shipping_method_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initShippingFeatures() async {
  sl.registerLazySingleton<ShippingMethodDatasource>(
      () => ShippingMethodDatasourceImpl());
}
