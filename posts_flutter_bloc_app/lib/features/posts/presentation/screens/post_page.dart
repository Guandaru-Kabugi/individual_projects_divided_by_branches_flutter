import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posts_flutter_bloc_app/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:posts_flutter_bloc_app/features/posts/presentation/widgets/post_tile.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {

  @override
  void initState() {
    context.read<PostsBloc>().add(FetchPostsEvent());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Posts Page'),
      ),
      body: BlocBuilder<PostsBloc, PostsState>(
        builder:(context, state) {
          if (state is PostLoadingState) {
            return Center(child: CircularProgressIndicator(),);
          }else if (state is PostLoadedSuccessState) {
            return ListView.builder(
              
              itemCount: state.posts.length,
              itemBuilder:(context, index) {
                final post = state.posts[index];
                return PostTileWidget(post: post);
              },);
          }else if (state is PostErrorState) {
            return Center(child: Text(state.message),);
          }
          else{
            return Center(child: Text(''),);
          }
        },),
    );
  }
}