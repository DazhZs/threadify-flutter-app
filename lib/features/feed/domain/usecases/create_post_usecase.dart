import 'package:either_dart/either.dart';
import '../../../../core/error/failures.dart';
import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class CreatePostUseCase {
  final PostRepository repository;

  CreatePostUseCase({required this.repository});

  Future<Either<Failure, PostEntity>> call(String content) async {
    return await repository.createPost(content);
  }
}
