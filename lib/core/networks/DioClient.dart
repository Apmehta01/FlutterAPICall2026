import 'package:demoapicall/core/constants/Constants.dart';
import 'package:dio/dio.dart';

class DioClient {
  DioClient._();

  static final Dio dio = Dio(
      BaseOptions(
        baseUrl: Constants.baseURL,
        connectTimeout: Duration(seconds: 15),
        receiveTimeout: Duration(seconds: 15),
        headers: {Constants.contentTypeKey: Constants.contentTypeValue},
      ),
    )
    ..interceptors.add(
      LogInterceptor(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
      ),
    );
}
