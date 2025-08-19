import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/presentation/bloc_posts/posts_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/presentation/listeners/post_listeners.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/presentation/widgets/post_item.dart';
import 'package:flutter_posts_tokens_bloc_application/homepage.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  @override
  void initState() {
    context.read<PostsBloc>().add(PostsInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // custom back icon
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => HomePage()),
              (route) => false, // removes all previous routes
            );
          },
        ),
        title: Center(
          child: Text(
            'Posts',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
          ),
        ),
        backgroundColor: Theme.of(context).primaryColorDark,
      ),
      body: BlocConsumer<PostsBloc, PostsState>(
        listener: (context, state) => postListener(context, state),
        builder: (context, state) {
          if (state is PostLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is PostSuccessState) {
            final posts = state.posts;
            if (posts.isEmpty) {
              return Center(child: Text('No posts available at the moment'));
            }
            return RefreshIndicator(
              onRefresh: () async {
                context.read<PostsBloc>().add(PostsInitialEvent());
              },
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return PostItem(postEntity: posts[index]);
                },
              ),
            );
          } else if (state is PostErrorState) {
            return Center(child: Text("Error: ${state.message}"));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
