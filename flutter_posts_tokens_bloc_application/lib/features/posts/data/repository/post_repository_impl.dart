import 'package:flutter_posts_tokens_bloc_application/features/posts/data/datasources/post_remote_datasource.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/entities/post_entity.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/repository/post_repository.dart';

class PostRepositoryImpl extends PostRepository{
  final PostRemoteDatasource postRemoteDatasource;

  PostRepositoryImpl({required this.postRemoteDatasource});
  @override
  Future<List<PostEntity>> getPosts() {
    return postRemoteDatasource.getPosts();
  }
}