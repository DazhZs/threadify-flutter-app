import 'package:either_dart/either.dart';
import '../../../../core/error/failures.dart';
import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class GetPostsUseCase {
  final PostRepository repository;

  GetPostsUseCase({required this.repository});

  Future<Either<Failure, List<PostEntity>>> call() async {
    return await repository.getPosts();
  }
}
