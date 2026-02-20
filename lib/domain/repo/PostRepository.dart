
import 'package:demoapicall/data/model/post_model.dart';

abstract class PostRepository{
  Future<List<PostModel>> fetchPosts();
}