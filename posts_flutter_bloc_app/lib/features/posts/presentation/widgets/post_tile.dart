import 'package:flutter/material.dart';
import 'package:posts_flutter_bloc_app/features/posts/domains/entities/post.dart';

class PostTileWidget extends StatelessWidget {
  final Post post;
  const PostTileWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(post.title),
      tileColor: Colors.teal,
      subtitle: Text(post.body),
      leading: CircleAvatar(child: Text(post.id.toString()),),
    );
  }
}