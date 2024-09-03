import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

void initMessageFeatures() async {
  sl.registerLazySingleton<MessageDatasource>(() => MessageDatasourceImpl());
}
