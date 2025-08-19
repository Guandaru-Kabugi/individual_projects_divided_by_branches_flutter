import 'package:flutter/material.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/entities/post_entity.dart';

class PostItem extends StatelessWidget {
  final PostEntity postEntity;
  const PostItem({super.key, required this.postEntity});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              postEntity.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '@${postEntity.authorUsername}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                Text(
                  postEntity.postedDate.toLocal().toString().split(' ')[0],
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: 15,),
            Text(postEntity.content, style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
      ),
        

    );
  }
}