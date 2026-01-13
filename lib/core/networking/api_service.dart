import 'package:dio/dio.dart';

class ApiService {
  final Dio dio;
  static const String _apiKey = '3b66331f2885421a8daca31e573ae71f';

  ApiService._(this.dio);

  static Future<ApiService> create() async {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        baseUrl: 'https://newsapi.org//v2/',
        receiveDataWhenStatusError: true,
        headers: {'Content-Type': 'application/json'},
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // إضافة API Key إلى query parameters
          options.queryParameters['apiKey'] = _apiKey;
          handler.next(options);
        },
      ),
    );

    return ApiService._(dio);
  }

  Future<Response> getData({
    required String endPoint,
    Map<String, dynamic>? query,
  }) async {
    return await dio.get(endPoint, queryParameters: query);
  }

  Future<Response> postData({
    required String endPoint,
    Map<String, dynamic>? query,
    Map<String, dynamic>? data,
  }) async {
    return await dio.post(endPoint, queryParameters: query, data: data);
  }

  Future<Response> putData({
    required String endPoint,
    Map<String, dynamic>? query,
    Map<String, dynamic>? data,
  }) async {
    return await dio.put(endPoint, queryParameters: query, data: data);
  }

  Future<Response> deleteData({
    required String endPoint,
    Map<String, dynamic>? query,
  }) async {
    return await dio.delete(endPoint, queryParameters: query);
  }
}
