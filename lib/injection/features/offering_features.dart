import 'package:secondhand_ecommerce/data/datasource/offering_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initOfferingFeatures() {
  {
    sl.registerLazySingleton<OfferingRemoteDatasource>(
        () => OfferingRemoteDatasourceImpl());
  }
}
