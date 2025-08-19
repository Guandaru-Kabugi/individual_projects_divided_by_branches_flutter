import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:posts_flutter_bloc_app/features/posts/data/models/post_model.dart';

class PostRemoteDataSource {
  Future<List<PostModel>> fetchPosts() async {
    var client = http.Client();
    try {
      final response = await client.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
        'User-Agent': 'PostsFlutterApp/1.0',
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      );

      if (response.statusCode == 200) {
        final List<dynamic> decodedResponse = json.decode(response.body);
        final postsList = decodedResponse
            .map(
              (jsonItem) =>
                  PostModel.fromJson(jsonItem as Map<String, dynamic>),
            )
            .toList();

        print(postsList);
        return postsList;
      } else {
        throw Exception('Failed to load posts. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching posts: $e');
    } finally {
      client.close();
    }
  }
}
