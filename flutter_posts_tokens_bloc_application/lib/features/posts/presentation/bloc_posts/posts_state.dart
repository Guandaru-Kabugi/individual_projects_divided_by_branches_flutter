part of 'posts_bloc.dart';

abstract class PostsState extends Equatable {
  const PostsState();
  
  @override
  List<Object> get props => [];
}

final class PostsInitial extends PostsState {
   const PostsInitial();
}

class PostLoadingState extends PostsState{

  const PostLoadingState();
}
class PostSuccessState extends PostsState{

  final List<PostEntity> posts;

  const PostSuccessState({required this.posts});

   @override
  List<Object> get props => [posts];
}
class PostErrorState extends PostsState{

  final String message;

  const PostErrorState({required this.message});

   @override
  List<Object> get props => [message];
}

class PostAuthExpiredState extends PostsState {
  const PostAuthExpiredState();
}
