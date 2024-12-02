import 'package:get_it/get_it.dart';
import 'package:secondhand_ecommerce/injection/features/address_features.dart';
import 'package:secondhand_ecommerce/injection/features/message_features.dart';
import 'package:secondhand_ecommerce/injection/features/offering_features.dart';
import 'package:secondhand_ecommerce/injection/features/order_features.dart';
import 'package:secondhand_ecommerce/injection/features/product_features.dart';
import 'package:secondhand_ecommerce/injection/features/shipping_features.dart';
import 'package:secondhand_ecommerce/injection/features/signin_features.dart';
import 'package:secondhand_ecommerce/injection/features/signup_features.dart';
import 'package:secondhand_ecommerce/injection/features/user_features.dart';

GetIt sl = GetIt.instance;

void init() {
  initSignupFeatures();
  initSigninFeatues();
  initProductFeatures();
  initMessageFeatures();
  initUserFeatures();
  initOfferingFeatures();
  initAddressFeatures();
  initShippingFeatures();
  initOrderFeatures();
}
