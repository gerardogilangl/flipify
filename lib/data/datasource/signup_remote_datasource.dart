import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';

abstract class SignupRemoteDatasource {
  Future<Map<String, dynamic>> requestSignup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
}

class SignupRemoteDatasourceImpl implements SignupRemoteDatasource {
  @override
  Future<Map<String, dynamic>> requestSignup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(Uri.parse(ApiClients.registerUrl),
          headers: {
            HttpHeaders.contentTypeHeader: 'application/json',
          },
          body: json.encode(
            {
              "email": email,
              "first_name": firstName,
              "last_name": lastName,
              "password": password
            },
          ));

      return json.decode(response.body);
    } on SocketException {
      throw const RemoteException(message: 'Timeout');
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }
}
