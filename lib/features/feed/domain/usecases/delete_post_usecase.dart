import 'package:either_dart/either.dart';
import '../../../../core/error/failures.dart';
import '../repositories/post_repository.dart';

class DeletePostUseCase {
  final PostRepository repository;

  DeletePostUseCase({required this.repository});

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deletePost(id);
  }
}
