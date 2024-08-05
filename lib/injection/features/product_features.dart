import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initProductFeatures() async {
  sl.registerLazySingleton<ProductRemoteDatasource>(
      () => ProductRemoteDatasourceImpl());
}
