import 'package:demoapicall/data/model/post_model.dart';
import 'package:demoapicall/data/source/remote/PostApiService.dart';
import 'package:demoapicall/domain/repo/PostRepository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostApiService apiService;

  PostRepositoryImpl(this.apiService);

  @override
  Future<List<PostModel>> fetchPosts() {
    return apiService.fetchPosts();
  }
}
