import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/entities/post_entity.dart';

abstract class PostRepository {
  Future<List<PostEntity>> getPosts ();  
}