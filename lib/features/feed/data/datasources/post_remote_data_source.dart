import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/post_model.dart';

const String _baseUrl = 'http://192.168.130.65:3000';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> getPosts();

  Future<PostModel> createPost(String content);

  Future<void> deletePost(int id);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final http.Client client;

  PostRemoteDataSourceImpl({required this.client});

  @override
  Future<List<PostModel>> getPosts() async {
    final uri = Uri.parse('$_baseUrl/posts');
    try {
      final response = await client.get(
        uri,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => PostModel.fromJson(json)).toList();
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw NetworkException();
    }
  }

  @override
  Future<PostModel> createPost(String content) async {
    final uri = Uri.parse('$_baseUrl/posts');
    try {
      final response = await client.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'content': content}),
      );

      if (response.statusCode == 201) {
        return PostModel.fromJson(json.decode(response.body));
      } else {
        throw ServerException(message: 'No se pudo crear el post.');
      }
    } catch (e) {
      throw NetworkException(message: 'Error de conexión al crear el post.');
    }
  }

  @override
  Future<void> deletePost(int id) async {
    final uri = Uri.parse('$_baseUrl/posts/$id');
    try {
      final response = await client.delete(
        uri,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 204) {
        throw ServerException(message: 'No se pudo eliminar el post.');
      }
    } catch (e) {
      throw NetworkException(message: 'Error de conexión al eliminar el post.');
    }
  }
}
