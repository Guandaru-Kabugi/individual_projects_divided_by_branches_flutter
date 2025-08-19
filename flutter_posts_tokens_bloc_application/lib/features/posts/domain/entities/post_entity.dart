import 'package:equatable/equatable.dart';

class PostEntity extends Equatable {
  final int postId;
  final String authorUsername;
  final String title;
  final String content;
  final DateTime postedDate;

  const PostEntity({
    required this.postId,
    required this.authorUsername,
    required this.title,
    required this.content,
    required this.postedDate,
  });
  @override
  List<Object?> get props => [postId, authorUsername];
}
