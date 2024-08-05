import 'dart:convert';
import 'dart:io';

import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';
import 'package:http/http.dart' as http;

abstract class ProductRemoteDatasource {
  Future<Map<String, dynamic>> fetchProducts();
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  @override
  Future<Map<String, dynamic>> fetchProducts() async {
    try {
      final response =
          await http.get(Uri.parse(ApiClients.productUrl), headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
      });

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }
}
