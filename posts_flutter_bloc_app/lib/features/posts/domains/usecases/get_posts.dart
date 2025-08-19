import 'package:posts_flutter_bloc_app/features/posts/domains/entities/post.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/repositories/post_repository.dart';

class GetPosts {

  final PostRepository postRepository;

  GetPosts({required this.postRepository});

  Future<List<Post>> call() async{
    return await postRepository.getPosts(); //an implementation of the abstract repository
  }

}