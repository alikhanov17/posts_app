import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../models/post.dart';

final postApiServiceProvider = Provider<ApiService>((ref) => ApiService());

final postsProvider = FutureProvider<List<Post>>((ref) {
  return ref.read(postApiServiceProvider).getPosts();
});
