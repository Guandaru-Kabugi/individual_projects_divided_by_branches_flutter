import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_posts_tokens_bloc_application/core/utilities/storage.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/models/user_login_auth_model.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/models/user_signup_auth_model.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
class AuthRemoteDatasource {
  final String baseUrl = 'http://10.0.2.2:9999';

  Future<String> register(UserSignupAuthModel userSignUpModel) async{
    try {
      final url = Uri.parse('$baseUrl/api/users/register');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(userSignUpModel.toJson()),
        ).timeout(Duration(seconds: 5));
      if (response.statusCode != 200 && response.statusCode !=201) {
        throw Exception('Failed to Sign Up User: ${response.body}');     
      }
      return response.body;
    }on TimeoutException {
      throw Exception('Request Time Out. Try Again Later');
    } on SocketException {
      throw Exception('No Internet. Try Again Later');
    } catch (e) {
      throw Exception('Unexpected Error: $e');
    }
  }

  //login
  Future<Map<String, dynamic>> login(UserLoginAuthModel userLoginModel) async{
    try {
      final url = Uri.parse('$baseUrl/api/users/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(userLoginModel.toJson()),
        ).timeout(Duration(seconds: 5));
      if (response.statusCode != 200 && response.statusCode !=201) {
        throw Exception('Failed to Login User: ${response.body}');     
      }
      final decodedBody = json.decode(response.body);
      //print(decodedBody);
      if (decodedBody is! Map<String, dynamic>) {
        throw Exception('An error occurred decoding the response body: ${response.body}');
      }
      return decodedBody;
    } on TimeoutException {
      throw Exception('Request Time Out. Try Again Later');
    } on SocketException {
      throw Exception('No Internet. Try Again Later');
    } catch (e) {
      print(e.toString());
      throw Exception('Unexpected Error: $e');
    }
  }
  Future<bool> isTokenExpired() async{
    final SecureStorage secureStorage = SecureStorage();
    final token = await secureStorage.readSecureData('accessToken');

    if(token == null){
      return true;
    }
    
    print('accessed token here: $token');
    bool isExpired = JwtDecoder.isExpired(token);
    return isExpired;

  }
}
