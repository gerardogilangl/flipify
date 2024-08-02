import 'package:secondhand_ecommerce/data/datasource/signin_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initSigninFeatues() {
  sl.registerLazySingleton<SigninRemoteDatasource>(
      () => SigninRemoteDatasourceImpl());
}
