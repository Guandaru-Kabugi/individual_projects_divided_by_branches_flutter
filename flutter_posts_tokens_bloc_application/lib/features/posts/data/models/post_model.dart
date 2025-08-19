import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.postId,
    required super.authorUsername,
    required super.title,
    required super.content,
    required super.postedDate,
  });

  //map
 
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      postId: json['postId'],
      authorUsername: json['authorUsername'],
      title: json['title'],
      content: json['content'],
      postedDate: DateTime.parse(json['postedDate']),
    );}
}
