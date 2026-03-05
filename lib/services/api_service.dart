import 'package:dio/dio.dart';
import '../models/post.dart';

class ApiService {
  ApiService() : _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  final Dio _dio;

  Future<List<Post>> getPosts() async {
    final response = await _dio.get('/posts');
    final data = response.data as List<dynamic>;
    return data
        .map((json) => Post.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
