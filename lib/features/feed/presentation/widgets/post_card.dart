import 'package:flutter/material.dart';
import '../../../../core/utils/app_theme.dart';
import '../../domain/entities/post_entity.dart';
import '../../../post_details/presentation/screens/post_details_screen.dart';

class PostCard extends StatefulWidget {
  final PostEntity post;
  final VoidCallback onDelete;

  const PostCard({super.key, required this.post, required this.onDelete});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiked = false;
  double _iconSize = AppTheme.iconSize;

  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Eliminar publicación',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
          content: const Text(
            '¿Estás seguro de que deseas eliminar esta publicación?',
            style: TextStyle(fontSize: 15),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: Text(
                'Eliminar',
                style: TextStyle(
                  color: AppTheme.deleteRed,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () {
                widget.onDelete();
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext bottomSheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.delete_outline, color: AppTheme.deleteRed),
                title: Text(
                  'Eliminar',
                  style: TextStyle(
                    color: AppTheme.deleteRed,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                  _showDeleteConfirmationDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.report_outlined),
                title: const Text('Reportar'),
                onTap: () => Navigator.pop(bottomSheetContext),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _iconSize = _isLiked ? AppTheme.iconSize + 4 : AppTheme.iconSize;
    });
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() {
          _iconSize = AppTheme.iconSize;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final heroTag = 'post_avatar_${widget.post.id}';

    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => PostDetailsScreen(post: widget.post)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.cardPaddingHorizontal,
          vertical: AppTheme.cardPaddingVertical,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: heroTag,
              child: CircleAvatar(
                radius: AppTheme.avatarRadius,
                backgroundImage: NetworkImage(widget.post.userAvatar),
                backgroundColor: AppTheme.lightGray,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PostHeader(
                    userName: widget.post.userName,
                    onMoreOptions: () => _showMoreOptions(context),
                  ),
                  const SizedBox(height: 4),
                  _PostContent(content: widget.post.content),
                  const SizedBox(height: 12),
                  _PostActions(
                    likes: widget.post.likes,
                    isLiked: _isLiked,
                    iconSize: _iconSize,
                    onLikeTapped: _toggleLike,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  final String userName;
  final VoidCallback onMoreOptions;

  const _PostHeader({required this.userName, required this.onMoreOptions});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(userName, style: AppTheme.userNameStyle)),
        IconButton(
          icon: Icon(Icons.more_horiz, color: AppTheme.secondaryGray, size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: onMoreOptions,
        ),
      ],
    );
  }
}

class _PostContent extends StatelessWidget {
  final String content;

  const _PostContent({required this.content});

  @override
  Widget build(BuildContext context) {
    return Text(content, style: AppTheme.postContentStyle);
  }
}

class _PostActions extends StatelessWidget {
  final int likes;
  final bool isLiked;
  final double iconSize;
  final VoidCallback onLikeTapped;

  const _PostActions({
    required this.likes,
    required this.isLiked,
    required this.iconSize,
    required this.onLikeTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onLikeTapped,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeInOut,
                  width: iconSize,
                  height: iconSize,
                  child: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? AppTheme.likeRed : AppTheme.secondaryGray,
                    size: iconSize,
                  ),
                ),
                const SizedBox(width: 4),
                Text(likes.toString(), style: AppTheme.likesCountStyle),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Icon(
              Icons.chat_bubble_outline,
              color: AppTheme.secondaryGray,
              size: AppTheme.iconSize,
            ),
          ),
        ),
        const SizedBox(width: 16),
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Icon(
              Icons.repeat,
              color: AppTheme.secondaryGray,
              size: AppTheme.iconSize,
            ),
          ),
        ),
        const SizedBox(width: 16),
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Icon(
              Icons.send_outlined,
              color: AppTheme.secondaryGray,
              size: AppTheme.iconSize,
            ),
          ),
        ),
      ],
    );
  }
}
