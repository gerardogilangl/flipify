import 'package:hive/hive.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';

class LocalDatasource {
  late Box<LoginModels> login;

  static LocalDatasource? _instance;

  LocalDatasource._();

  factory LocalDatasource() => _instance ??= LocalDatasource._();

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(LoginModelsImplAdapter());
    }

    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(LoginUserDataImplAdapter());
    }

    if (Hive.isBoxOpen('login')) {
      login = Hive.box('login');
    } else {
      login = await Hive.openBox<LoginModels>('login');
    }
  }

  LoginModels? get loginData =>
      login.values.isEmpty ? null : login.values.first;

  bool get loginDataIsEmpty => login.isEmpty;

  Future<void> insertLoginData(LoginModels logind) async {
    // try {
    await login.add(logind);
    // } catch (e) {
    //   throw RemoteException(message: e.toString());
    // }
  }

  Future<void> deleteLoginData() async {
    try {
      await login.clear();
      await login.delete(0);
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }
}
