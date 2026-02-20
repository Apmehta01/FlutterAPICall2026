import 'package:demoapicall/core/constants/Constants.dart';
import 'package:demoapicall/data/model/post_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

//dart run build_runner build --delete-conflicting-outputs
part 'PostApiService.g.dart';

@RestApi(baseUrl: Constants.baseURL)
abstract class PostApiService {
  factory PostApiService(Dio dio, {String baseUrl}) = _PostApiService;

  @GET(Constants.endPoint)
  Future<List<PostModel>> fetchPosts();
}
