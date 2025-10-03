import 'package:either_dart/either.dart';
import '../../../../core/error/failures.dart';
import '../entities/post_entity.dart';

abstract class PostRepository {
  Future<Either<Failure, List<PostEntity>>> getPosts();

  Future<Either<Failure, PostEntity>> createPost(String content);

  Future<Either<Failure, void>> deletePost(int id);
}
