import 'package:flutter/material.dart';
import '../../../../core/error/failures.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../../domain/usecases/create_post_usecase.dart';
import '../../domain/usecases/delete_post_usecase.dart';
import 'feed_state.dart';

class FeedProvider extends ChangeNotifier {
  final GetPostsUseCase getPostsUseCase;
  final CreatePostUseCase createPostUseCase;
  final DeletePostUseCase deletePostUseCase;

  FeedProvider({
    required this.getPostsUseCase,
    required this.createPostUseCase,
    required this.deletePostUseCase,
  });

  FeedState _state = const FeedState();
  FeedState get state => _state;

  bool _isCreatingPost = false;
  bool get isCreatingPost => _isCreatingPost;

  Future<void> loadPosts() async {
    _setState(state.copyWith(status: Status.loading));

    final result = await getPostsUseCase();

    result.fold(
      (failure) {
        final errorMessage = _mapFailureToMessage(failure);
        _setState(
          state.copyWith(
            status: Status.error,
            errorMessage: errorMessage,
            posts: [],
          ),
        );
      },
      (posts) {
        _setState(
          state.copyWith(
            status: Status.success,
            posts: posts,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<bool> createNewPost(String content) async {
    _isCreatingPost = true;
    notifyListeners();

    final result = await createPostUseCase(content);

    bool success = false;
    result.fold(
      (failure) {
        print(_mapFailureToMessage(failure));
        success = false;
      },
      (newPost) {
        final updatedPosts = [newPost, ..._state.posts];
        _setState(
          _state.copyWith(
            posts: updatedPosts,
          ),
        );
        success = true;
      },
    );

    _isCreatingPost = false;
    notifyListeners();

    return success;
  }

  Future<bool> deleteExistingPost(int id) async {
    final result = await deletePostUseCase(id);
    bool wasSuccessful = false;

    result.fold(
      (failure) {
        print(_mapFailureToMessage(failure));
        wasSuccessful = false;
      },
      (_) {
        final updatedPosts = _state.posts
            .where((post) => post.id != id)
            .toList();
        _setState(_state.copyWith(posts: updatedPosts));
        wasSuccessful = true;
      },
    );
    return wasSuccessful;
  }

  void _setState(FeedState newState) {
    _state = newState;
    notifyListeners();
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return 'Error del Servidor: No se pudieron cargar los posts. Intenta más tarde.';
    } else if (failure is NetworkFailure) {
      return 'Error de Conexión: Revisa tu conexión a internet.';
    }
    return 'Ocurrió un error inesperado. Por favor, inténtalo de nuevo.';
  }
}
