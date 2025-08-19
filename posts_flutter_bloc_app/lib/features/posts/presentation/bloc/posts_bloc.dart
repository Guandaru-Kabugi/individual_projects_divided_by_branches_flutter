import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/entities/post.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/usecases/get_posts.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {

  final GetPosts getPosts;
  PostsBloc(this.getPosts) : super(PostsInitial()) {
    on<FetchPostsEvent>(fetchPostsEvent);    
  }

  FutureOr<void> fetchPostsEvent(FetchPostsEvent event, Emitter<PostsState> emit) async{
    emit(PostLoadingState());

    try {
      final posts = await getPosts();
      emit(PostLoadedSuccessState(posts: posts));
    } catch (e) {
      print('Error while loading posts: $e');
      emit(PostErrorState(message: 'Failed to Load Posts'));
    }
  }
}
