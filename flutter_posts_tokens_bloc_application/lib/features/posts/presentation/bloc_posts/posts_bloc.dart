import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_posts_tokens_bloc_application/core/errors/unauthorized.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/entities/post_entity.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/usecases/posts.dart';
//import 'package:flutter_posts_tokens_bloc_application/presentation/bloc_auth/auth_bloc.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final Posts posts;
  PostsBloc(this.posts) : super(PostsInitial()) {
    on<PostsInitialEvent>(postsInitialEvent);
  }

  FutureOr<void> postsInitialEvent(PostsInitialEvent event, Emitter<PostsState> emit) async{
    try {
      emit(PostLoadingState());
      final List<PostEntity> postsData = await posts.getPosts();
      emit(PostSuccessState(posts: postsData));
    } on Unauthorized{
      emit(PostAuthExpiredState());
    }catch (e) {
      print(e.toString());
      emit(PostErrorState(message: e.toString()));
    }
    
  }
}
