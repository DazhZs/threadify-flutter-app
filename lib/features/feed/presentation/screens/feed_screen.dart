import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_theme.dart';
import '../../domain/entities/post_entity.dart';
import '../providers/feed_provider.dart';
import '../providers/feed_state.dart';
import '../widgets/post_card.dart';
import 'create_post_screen.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final _listKey = GlobalKey<AnimatedListState>();

  void _onDeleteItem(PostEntity post) {
    final feedProvider = context.read<FeedProvider>();
    final index = feedProvider.state.posts.indexOf(post);

    if (index != -1) {
      _listKey.currentState?.removeItem(index, (context, animation) {
        return SizeTransition(
          sizeFactor: animation,
          child: Column(
            children: [
              PostCard(post: post, onDelete: () {}),
              const Divider(height: 1),
            ],
          ),
        );
      }, duration: const Duration(milliseconds: 300));
      feedProvider.deleteExistingPost(post.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Threadify'),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const CreatePostScreen()));
        },
        child: const Icon(Icons.edit_outlined),
      ),
      body: Consumer<FeedProvider>(
        builder: (context, feedProvider, child) {
          switch (feedProvider.state.status) {
            case Status.loading:
              return const Center(child: CircularProgressIndicator());
            case Status.error:
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        feedProvider.state.errorMessage ?? 'Ocurrió un error',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextButton(
                        onPressed: () => feedProvider.loadPosts(),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          backgroundColor: AppTheme.primaryBlack,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              );
            case Status.success:
              return RefreshIndicator(
                onRefresh: () => feedProvider.loadPosts(),
                child: AnimatedList(
                  key: _listKey,
                  initialItemCount: feedProvider.state.posts.length,
                  itemBuilder: (context, index, animation) {
                    final post = feedProvider.state.posts[index];
                    return SizeTransition(
                      sizeFactor: animation,
                      child: Column(
                        children: [
                          PostCard(
                            post: post,
                            onDelete: () => _onDeleteItem(post),
                          ),
                          const Divider(height: 1),
                        ],
                      ),
                    );
                  },
                ),
              );

            case Status.initial:
              return const Center(child: Text('Iniciando...'));
          }
        },
      ),
    );
  }
}
