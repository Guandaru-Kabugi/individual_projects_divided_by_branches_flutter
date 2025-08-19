import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/entities/post_entity.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/repository/post_repository.dart';

class Posts {

  final PostRepository postRepository;

  Posts({required this.postRepository});

  Future<List<PostEntity>> getPosts(){
    return postRepository.getPosts();
  }
}