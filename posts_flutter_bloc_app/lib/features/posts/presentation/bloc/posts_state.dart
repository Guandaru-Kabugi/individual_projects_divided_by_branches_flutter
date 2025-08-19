part of 'posts_bloc.dart';

@immutable
abstract class PostsState {}

final class PostsInitial extends PostsState {}

//load
class PostLoadingState extends PostsState{}

//success
class PostLoadedSuccessState extends PostsState{
  final List<Post> posts;

  PostLoadedSuccessState({required this.posts});
}

//error
class PostErrorState extends PostsState{
  final String message;

  PostErrorState({required this.message});
}