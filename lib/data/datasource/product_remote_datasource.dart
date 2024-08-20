import 'dart:convert';
import 'dart:io';

import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class ProductRemoteDatasource {
  Future<List<dynamic>> fetchProducts();

  Future<Map<String, dynamic>> createProduct({
    required String title,
    required String category,
    required String description,
    required int price,
    required int dimensionWidth,
    required int dimensionHeight,
    required int dimensionLength,
    required int dimensionWeight,
    required String brand,
    required String material,
    required String condition,
  });

  Future<Map<String, dynamic>> uploadImage({
    required String id,
    required File file,
  });
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<List<dynamic>> fetchProducts() async {
    try {
      final response =
          await http.get(Uri.parse(ApiClients.productsUrl), headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
      });

      return json.decode(response.body) as List<dynamic>;
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> createProduct({
    required String title,
    required String category,
    required String description,
    required int price,
    required int dimensionWidth,
    required int dimensionHeight,
    required int dimensionLength,
    required int dimensionWeight,
    required String brand,
    required String material,
    required String condition,
  }) async {
    try {
      var token = !localDatasource.loginDataIsEmpty
          ? localDatasource.loginData!.token
          : '';

      print(ApiClients.newProductUrl);

      print(json.encode({
        "title": title,
        "category": category,
        "description": description,
        "price": price,
        "dimension_width": dimensionWidth,
        "dimension_height": dimensionHeight,
        "dimension_length": dimensionLength,
        "dimension_weight": dimensionWeight,
        "brand": brand,
        "material": material,
        "stock": 3,
        "sku": "12899944",
        "condition": condition,
        "tags": ["ok", "yes"]
      }));

      print(token);

      final response = await http.post(Uri.parse(ApiClients.newProductUrl),
          headers: {
            HttpHeaders.authorizationHeader: "Bearer $token",
            HttpHeaders.contentTypeHeader: 'application/json',
          },
          body: json.encode({
            "title": title,
            "category": category,
            "description": description,
            "price": price,
            "dimension_width": dimensionWidth,
            "dimension_height": dimensionHeight,
            "dimension_length": dimensionLength,
            "dimension_weight": dimensionWeight,
            "brand": brand,
            "material": material,
            "stock": 3,
            "sku": "12899944",
            "condition": condition,
            "tags": ["ok", "yes"]
          }));

      print(response.body);

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      print('dsini');
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> uploadImage({
    required String id,
    required File file,
  }) async {
    try {
      var token = !localDatasource.loginDataIsEmpty
          ? localDatasource.loginData!.token
          : '';

      final request = http.MultipartRequest(
          'POST', Uri.parse(ApiClients.productImageUrl(id: id)));

      request.headers['Authorization'] = 'Bearer $token';
      var files = await http.MultipartFile.fromPath('file', file.path);

      request.files.add(files);

      request.send().then((val) {
        print(val.statusCode);
        if (val.statusCode == 200) {
          return {'message': 'UPLOADED'};
        }
      });
      return {};
    } catch (e) {
      print('disini');
      throw RemoteException(message: e.toString());
    }
  }
}
