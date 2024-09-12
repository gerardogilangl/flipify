import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class UserRemoteDatasource {
  Future<Map<String, dynamic>> updateLocation({
    required String location,
  });
}

class UserRemoteDatasourceImpl implements UserRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<Map<String, dynamic>> updateLocation(
      {required String location}) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';
      final response =
          await http.post(Uri.parse(ApiClients.locationUrl), headers: {
        HttpHeaders.authorizationHeader: 'Bearer $token',
      }, body: {
        "location": location,
      });

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
