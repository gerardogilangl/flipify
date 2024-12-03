import 'dart:convert';
import 'dart:io';

import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';
import 'package:http/http.dart' as http;

import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class ProductRemoteDatasource {
  Future<Map<String, dynamic>> fetchProducts({String? condition});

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
    required List<File> assets,
    required String stock,
  });

  Future<Map<String, dynamic>> uploadImage({
    required String id,
    required File file,
  });

  Future<Map<String, dynamic>> fetchProductDetail({
    required String productId,
    required String? buyerId,
    String? chatId,
  });

  Future<Map<String, dynamic>> wishlistNew({
    required String productId,
  });

  Future<Map<String, dynamic>> fetchWishlist();

  Future<Map<String, dynamic>> fetchCategory();

  Future<Map<String, dynamic>> fetchCondition();

  Future<Map<String, dynamic>> fetchMaterial();

  Future<Map<String, dynamic>> fetchOrderSeller();
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<Map<String, dynamic>> fetchProducts({String? condition}) async {
    try {
      var token = !localDatasource.loginDataIsEmpty
          ? localDatasource.loginData!.token
          : '';

      final response =
          await http.get(Uri.parse(ApiClients.productUrl), headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        HttpHeaders.authorizationHeader:
            condition != null ? 'Bearer $token' : '',
      });

      return json.decode(response.body);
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
    required List<File> assets,
    required String stock,
  }) async {
    try {
      var token = !localDatasource.loginDataIsEmpty
          ? localDatasource.loginData!.token
          : '';
      var request =
          http.MultipartRequest('POST', Uri.parse(ApiClients.productUrl));

      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';
      request.headers['Content-Type'] = 'multipart/form-data';
      for (var e in assets) {
        var fileBytes = await e.readAsBytes();
        var files = http.MultipartFile.fromBytes('assets', fileBytes,
            filename: 'mobileup.${e.path.split('.').last}');
        request.files.add(files);
      }

      request.fields['title'] = title;
      request.fields['category_id'] = category;
      request.fields['condition_id'] = condition;
      request.fields['brand_id'] = brand;
      request.fields['material_id'] = material;
      request.fields['description'] = description;
      request.fields['price'] = price.toString();
      request.fields['width'] = dimensionWidth.toString();
      request.fields['length'] = dimensionLength.toString();
      request.fields['height'] = dimensionHeight.toString();
      request.fields['weight'] = dimensionWeight.toString();
      request.fields['sku'] = stock;

      final response = await request.send();
      final respStr = await response.stream.bytesToString();

      return json.decode(respStr) as Map<String, dynamic>;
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

      if (sendRequest.statusCode == 200) {
        return {'message': 'UPLOADED'};
      } else {
        return {'message': 'FAILURE'};
      }
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> fetchProductDetail({
    required String productId,
    required String? buyerId,
    String? chatId,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(ApiClients.productDetaiUrl(id: productId, chatId: chatId)),
      );

      print(response.body);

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
      print(ApiClients.wishlistUrl);
      final response = await http.post(Uri.parse(ApiClients.wishlistUrl),
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer $token',
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.acceptHeader: 'application/json',
          },
          body: json.encode(
            {
              "product_id": productId,
            },
          ));

      if (response.statusCode == 200) {
        return {'status': true};
      }

      return {'status': false, 'message': json.decode(response.body)['error']};
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchWishlist() async {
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
  Future<Map<String, dynamic>> fetchCategory() async {
    try {
      final response = await http.get(Uri.parse(ApiClients.categoriesUrl));

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchCondition() async {
    try {
      final response = await http.get(Uri.parse(ApiClients.conditionUrl));

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchMaterial() async {
    try {
      final response = await http.get(Uri.parse(ApiClients.materialUrl));

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchOrderSeller() async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response =
          await http.get(Uri.parse(ApiClients.orderSellerUrl), headers: {
        HttpHeaders.authorizationHeader: "Bearer $token",
      });

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
