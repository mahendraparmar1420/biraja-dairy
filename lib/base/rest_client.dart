import 'package:dio/dio.dart';

import '../Constraint/rest_constraint.dart';
import 'app_interceptor.dart';

/// File Name :rest_client.dart
/// Created by: Mahendra Parmar
/// Created Date : 20-june-2023
/// Purpose : Main Api Class

class RestClient {
  static final _instance = RestClient._internal();

  Dio _dio = Dio();

  RestClient._internal() {
    _dio = Dio(BaseOptions(
      connectTimeout: 30000,
      receiveTimeout: 30000,
      baseUrl: RestConstants.baseURL,
      receiveDataWhenStatusError: true,
    ));

    _dio.options.contentType = Headers.formUrlEncodedContentType;

    _dio.interceptors.addAll([
      LogInterceptor(
        responseHeader: true,
        request: true,
        error: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
      ),
      AppInterceptor()
    ]);
  }

  factory RestClient() {
    return _instance;
  }

  Dio dio() => _dio;
}
