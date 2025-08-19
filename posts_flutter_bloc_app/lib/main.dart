import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posts_flutter_bloc_app/features/posts/data/datasources/post_remote_data_source.dart';
import 'package:posts_flutter_bloc_app/features/posts/data/repositories/post_repository_impl.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/usecases/get_posts.dart';
import 'package:posts_flutter_bloc_app/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:posts_flutter_bloc_app/features/posts/presentation/screens/post_page.dart';

void main() {
  final postRemoteDatasource = PostRemoteDataSource();
  final postRepository = PostRepositoryImpl(remoteDataSource: postRemoteDatasource);
  final getPosts = GetPosts(postRepository: postRepository);
  runApp(MyApp(getPosts: getPosts,));
}

class MyApp extends StatelessWidget {

  final GetPosts getPosts;
  const MyApp({super.key, required this.getPosts});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(create:(context) => PostsBloc(getPosts),
      child: PostPage(),),
    );
  }
}

