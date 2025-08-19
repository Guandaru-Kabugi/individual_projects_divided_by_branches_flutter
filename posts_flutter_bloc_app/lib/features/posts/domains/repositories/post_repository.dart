import 'package:posts_flutter_bloc_app/features/posts/domains/entities/post.dart';

abstract class PostRepository {
  Future<List<Post>> getPosts();
}