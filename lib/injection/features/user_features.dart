import 'package:secondhand_ecommerce/data/datasource/user_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initUserFeatures() {
  sl.registerLazySingleton<UserRemoteDatasource>(
      () => UserRemoteDatasourceImpl());
}
