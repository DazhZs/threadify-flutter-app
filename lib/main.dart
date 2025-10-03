import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'features/feed/data/datasources/post_remote_data_source.dart';
import 'features/feed/data/repositories/post_repository_impl.dart';
import 'features/feed/domain/usecases/get_posts_usecase.dart';
import 'features/feed/domain/usecases/create_post_usecase.dart';
import 'features/feed/domain/usecases/delete_post_usecase.dart';
import 'features/feed/presentation/providers/feed_provider.dart';
import 'features/feed/presentation/screens/feed_screen.dart';

void main() {
  final httpClient = http.Client();
  final remoteDataSource = PostRemoteDataSourceImpl(client: httpClient);
  final repositoryImpl = PostRepositoryImpl(remoteDataSource: remoteDataSource);
  final getPostsUseCase = GetPostsUseCase(repository: repositoryImpl);
  final createPostUseCase = CreatePostUseCase(repository: repositoryImpl);
  final deletePostUseCase = DeletePostUseCase(repository: repositoryImpl);

  runApp(
    MyApp(
      getPostsUseCase: getPostsUseCase,
      createPostUseCase: createPostUseCase,
      deletePostUseCase: deletePostUseCase,
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetPostsUseCase getPostsUseCase;
  final CreatePostUseCase createPostUseCase;
  final DeletePostUseCase deletePostUseCase;

  const MyApp({
    super.key,
    required this.getPostsUseCase,
    required this.createPostUseCase,
    required this.deletePostUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => FeedProvider(
            getPostsUseCase: getPostsUseCase,
            createPostUseCase: createPostUseCase,
            deletePostUseCase: deletePostUseCase,
          )..loadPosts(),
        ),
      ],
      child: MaterialApp(
        title: 'Threadify',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: FeedScreen(),
      ),
    );
  }
}
