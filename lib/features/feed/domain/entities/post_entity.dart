import 'package:flutter/foundation.dart';

@immutable
class PostEntity {
  final int id;
  final String userName;
  final String userAvatar;
  final String content;
  final int likes;
  final String timestamp;

  const PostEntity({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.content,
    required this.likes,
    required this.timestamp,
  });
}
