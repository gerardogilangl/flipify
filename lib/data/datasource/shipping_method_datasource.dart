import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';

abstract class ShippingMethodDatasource {
  Future<Map<String, dynamic>> fetchShippingMethod();
}

class ShippingMethodDatasourceImpl implements ShippingMethodDatasource {
  @override
  Future<Map<String, dynamic>> fetchShippingMethod() async {
    try {
      print(ApiClients.shippingMethodUrl);
      final response = await http.get(Uri.parse(ApiClients.shippingMethodUrl));

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
