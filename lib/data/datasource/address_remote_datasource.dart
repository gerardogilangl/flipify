import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class AddressRemoteDatasource {
  Future<Map<String, dynamic>> submit({
    required String name,
    required String phone,
    required String email,
    required String city,
    required String postalCode,
    required String address,
    required String notes,
    required String? latitude,
    required String? longitude,
  });

  Future<Map<String, dynamic>> fetchAddress();
}

class AddressRemoteDatasourceImpl implements AddressRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<Map<String, dynamic>> submit({
    required String name,
    required String phone,
    required String email,
    required String city,
    required String postalCode,
    required String address,
    required String notes,
    required String? latitude,
    required String? longitude,
  }) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response = await http.post(
        Uri.parse(ApiClients.deliveryDeliveryUrl),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.acceptCharsetHeader: 'application/json',
        },
        body: {
          'name': name,
          'phone': phone,
          'email': email,
          'city': city,
          'postal_code': postalCode,
          'address': address,
          'notes': notes,
        },
      );

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchAddress() async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response = await http.get(
        Uri.parse(ApiClients.deliveryDeliveryUrl),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.acceptCharsetHeader: 'application/json',
        },
      );

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
