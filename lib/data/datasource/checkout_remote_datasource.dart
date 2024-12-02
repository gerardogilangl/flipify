import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class CheckoutRemoteDatasource {
  Future<Map<String, dynamic>> placeOrder({
    required int subtotal,
    required String paymentMethod,
    required String addressId,
    required String deliveryType,
    required String productId,
    required List<Map<String, dynamic>> products,
  });

  Future<Map<String, dynamic>> fetchDetail({required String orderId});

  Future<Map<String, dynamic>> fetchMyOrder();
}

class CheckoutRemoteDatasourceImpl implements CheckoutRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<Map<String, dynamic>> placeOrder({
    required int subtotal,
    required String paymentMethod,
    required String addressId,
    required String deliveryType,
    required String productId,
    required List<Map<String, dynamic>> products,
  }) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response = await http.post(Uri.parse(ApiClients.orderUrl),
          headers: {
            HttpHeaders.authorizationHeader: "Bearer $token",
            HttpHeaders.contentTypeHeader: "application/json",
          },
          body: json.encode(
            {
              "subtotal": subtotal.toString(),
              "payment_method": paymentMethod,
              "address_id": addressId,
              "delivery_type": deliveryType,
              "product_id": productId,
              "products": products
            },
          ));
      print(json.encode(
        {
          "subtotal": subtotal.toString(),
          "payment_method": paymentMethod,
          "address_id": addressId,
          "delivery_type": deliveryType,
          "product_id": productId,
          "products": products
        },
      ));

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchDetail({required String orderId}) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response = await http
          .get(Uri.parse('${ApiClients.orderUrl}/$orderId'), headers: {
        HttpHeaders.authorizationHeader: 'Bearer $token',
      });

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchMyOrder() async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response =
          await http.get(Uri.parse(ApiClients.orderListUrl), headers: {
        HttpHeaders.authorizationHeader: 'Bearer $token',
      });

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }
}
