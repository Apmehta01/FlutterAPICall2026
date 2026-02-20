import 'package:demoapicall/core/constants/Constants.dart';
import 'package:demoapicall/data/model/login_request_model.dart';
import 'package:demoapicall/data/model/login_response_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

//dart run build_runner build --delete-conflicting-outputs
part 'LoginApiService.g.dart';

@RestApi(baseUrl: Constants.authBaseUrl)
abstract class LoginApiService {
  factory LoginApiService(Dio dio, {String baseUrl}) = _LoginApiService;

  @POST(Constants.loginEndPoint)
  Future<LoginResponseModel> login(@Body() LoginRequestModel request);
}
