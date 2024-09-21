import 'dart:convert';
import 'dart:io';

import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';
import 'package:http/http.dart' as http;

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

  Future<Map<String, dynamic>> fetchProductDetail({
    required String productId,
  });

  Future<Map<String, dynamic>> wishlistNew({
    required String productId,
  });

  Future<List<dynamic>> fetchWishlist();

  Future<List<dynamic>> fetchCategory();
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<List<dynamic>> fetchProducts() async {
    try {
      var token = !localDatasource.loginDataIsEmpty
          ? localDatasource.loginData!.token
          : '';
      print(token);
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

      // print(json.encode({
      //   "title": title,
      //   "category_id": 0,
      //   "description": description,
      //   "price": price,
      //   "dimension_width": dimensionWidth,
      //   "dimension_height": dimensionHeight,
      //   "dimension_length": dimensionLength,
      //   "dimension_weight": dimensionWeight,
      //   "brand": brand,
      //   "material": material,
      //   "stock": 3,
      //   "sku": "12899944",
      //   "condition": condition,
      //   "tags": ["ok", "yes"]
      // }));

      final response = await http.post(Uri.parse(ApiClients.newProductUrl),
          headers: {
            HttpHeaders.authorizationHeader: "Bearer $token",
            HttpHeaders.contentTypeHeader: 'application/json',
          },
          body: json.encode({
            "title": title,
            "category_id": int.parse(category),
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
      request.headers['Accept'] = 'application/json';
      request.headers['Content-Type'] = 'multipart/form-data';

      var fileBytes = await file.readAsBytes();

      var files = http.MultipartFile.fromBytes('file', fileBytes,
          filename: 'mobileup.${file.path.split('.').last}');

      request.files.add(files);

      var sendRequest = await request.send();
      var body = await http.Response.fromStream(sendRequest);

      print(body.body);
      if (sendRequest.statusCode == 200) {
        return {'message': 'UPLOADED'};
      } else {
        return {'message': 'FAILURE'};
      }
    } catch (e) {
      print(e);
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> fetchProductDetail({
    required String productId,
  }) async {
    try {
      final response =
          await http.get(Uri.parse(ApiClients.productDetaiUrl(id: productId)));

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> wishlistNew({required String productId}) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      final response = await http.post(Uri.parse(ApiClients.wishlistNewUrl),
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer $token',
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.acceptHeader: 'application/json',
          },
          body: json.encode(
            {
              "product_id": int.parse(productId),
            },
          ));

      print({
        "product_id": int.parse(productId),
      });

      if (response.statusCode == 200) {
        return {'status': true};
      }

      return {'status': false, 'message': json.decode(response.body)['error']};
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<dynamic>> fetchWishlist() async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response = await http.get(Uri.parse(ApiClients.wishlistUrl),
          headers: {HttpHeaders.authorizationHeader: 'Bearer $token'});

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List> fetchCategory() async {
    try {
      final response = await http.get(Uri.parse(ApiClients.categoriesUrl));

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }
}
