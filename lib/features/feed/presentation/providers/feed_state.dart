import '../../domain/entities/post_entity.dart';

enum Status { initial, loading, success, error }

class FeedState {
  final Status status;
  final List<PostEntity> posts;
  final String? errorMessage;

  const FeedState({
    this.status = Status.initial,
    this.posts = const [],
    this.errorMessage,
  });

  FeedState copyWith({
    Status? status,
    List<PostEntity>? posts,
    String? errorMessage,
  }) {
    return FeedState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
