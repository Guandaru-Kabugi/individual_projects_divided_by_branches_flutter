import 'package:posts_flutter_bloc_app/features/posts/data/datasources/post_remote_data_source.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/entities/post.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {

  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});
  @override
  Future<List<Post>> getPosts() async {
    return await remoteDataSource.fetchPosts();
  }
}