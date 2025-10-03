import 'package:flutter/material.dart';
import '../../../feed/domain/entities/post_entity.dart';
import '../../../../core/utils/app_theme.dart';

class PostDetailsScreen extends StatelessWidget {
  final PostEntity post;

  const PostDetailsScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final heroTag = 'post_avatar_${post.id}';

    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.cardPaddingHorizontal,
          vertical: AppTheme.cardPaddingVertical,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Hero(
                  tag: heroTag,
                  child: CircleAvatar(
                    radius: AppTheme.avatarRadius * 1.5,
                    backgroundImage: NetworkImage(post.userAvatar),
                    backgroundColor: AppTheme.lightGray,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    post.userName,
                    style: AppTheme.userNameStyle.copyWith(fontSize: 18),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              post.content,
              style: AppTheme.postContentStyle.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 24),
            Text(
              "Publicado el ${post.timestamp}",
              style: AppTheme.timestampStyle,
            ),
            const Divider(height: 32),
            Row(
              children: [
                Text(
                  post.likes.toString(),
                  style: AppTheme.userNameStyle.copyWith(fontSize: 15),
                ),
                const SizedBox(width: 8),
                const Text("Me gusta", style: AppTheme.timestampStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
