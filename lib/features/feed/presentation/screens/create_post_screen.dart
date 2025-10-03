import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_theme.dart';
import '../providers/feed_provider.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _submitPost() async {
    if (_textController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Escribe algo para publicar'),
          backgroundColor: AppTheme.deleteRed,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
      return;
    }

    final feedProvider = context.read<FeedProvider>();
    final success = await feedProvider.createNewPost(_textController.text);

    if (mounted) {
      if (success) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Publicación creada'),
            backgroundColor: Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Error al crear la publicación'),
            backgroundColor: AppTheme.deleteRed,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Nueva publicación',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Consumer<FeedProvider>(
              builder: (context, provider, child) {
                return TextButton(
                  onPressed: provider.isCreatingPost ? null : _submitPost,
                  style: TextButton.styleFrom(
                    backgroundColor: provider.isCreatingPost
                        ? AppTheme.lightGray
                        : AppTheme.primaryBlack,
                    foregroundColor: AppTheme.cardWhite,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    disabledBackgroundColor: AppTheme.lightGray,
                    disabledForegroundColor: AppTheme.secondaryGray,
                  ),
                  child: provider.isCreatingPost
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.secondaryGray,
                            ),
                          ),
                        )
                      : const Text(
                          'Publicar',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                );
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: AppTheme.avatarRadius,
                  backgroundColor: AppTheme.lightGray,
                  child: Icon(
                    Icons.person,
                    color: AppTheme.secondaryGray,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text('Usuario', style: AppTheme.userNameStyle),
              ],
            ),
            const SizedBox(height: 16),

            // Campo de texto
            Expanded(
              child: TextField(
                controller: _textController,
                autofocus: true,
                maxLines: null,
                expands: true,
                style: const TextStyle(fontSize: 15, height: 1.5),
                decoration: const InputDecoration(
                  hintText: '¿Qué está pasando?',
                  hintStyle: TextStyle(
                    color: AppTheme.secondaryGray,
                    fontSize: 15,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),

            // Barra de herramientas inferior
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.image_outlined,
                      color: AppTheme.secondaryGray,
                    ),
                    onPressed: () {
                      // Placeholder para agregar imágenes
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.gif_box_outlined,
                      color: AppTheme.secondaryGray,
                    ),
                    onPressed: () {
                      // Placeholder para agregar GIFs
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.poll_outlined,
                      color: AppTheme.secondaryGray,
                    ),
                    onPressed: () {
                      // Placeholder para agregar encuestas
                    },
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
