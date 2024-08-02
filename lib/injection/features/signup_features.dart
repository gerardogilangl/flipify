import 'package:secondhand_ecommerce/data/datasource/signup_remote_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initSignupFeatures() {
  sl.registerLazySingleton<SignupRemoteDatasource>(
      () => SignupRemoteDatasourceImpl());
}
