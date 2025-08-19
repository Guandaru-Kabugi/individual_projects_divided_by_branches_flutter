import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_posts_tokens_bloc_application/core/errors/unauthorized.dart';
import 'package:flutter_posts_tokens_bloc_application/core/utilities/storage.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/data/models/post_model.dart';
import 'package:http/http.dart' as http;

class PostRemoteDatasource {
  final String baseUrl = 'http://10.0.2.2:9999';

  Future<List<PostModel>> getPosts() async {
    final SecureStorage storage = SecureStorage();
    try {
      String? token = await storage.readSecureData('accessToken');
      if (token == null) {
        throw Unauthorized(message: "User not authenticated. No token found.");
      }
      final url = Uri.parse('$baseUrl/api/posts');
      final response = await http
          .get(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(Duration(seconds: 5));


       if (response.statusCode == 401) {
        final error = jsonDecode(response.body);  //decode json string
        if (error['message'].toString().contains('expired')) {
          print('Error caught');
          throw Unauthorized(message: 'Token Expired');
        }else{
          throw Exception('Unauthorized');
        }
      }
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('An error occurred: ${response.body}');
      }
     
      //we first decode
      final List<dynamic> decodedPosts = json.decode(response.body); //decode list of posts
      //map
      final posts = decodedPosts
          .map((postJson) => PostModel.fromJson(postJson))
          .toList(); //map to postentity

      return posts;
    } on TimeoutException {
      throw Exception('Request Time Out. Try Again Later');
    }  on Unauthorized {
      // ensures that the custom unauthorized exception is used and not the normal exception
      //when you ignore this, the error is returned as Exception and a bug is implemented
      rethrow;
    } on SocketException {
      throw Exception('No Internet. Try Again Later');
    } catch (e) {
      throw Exception('Unexpected Error: $e');
    }
  }
}
