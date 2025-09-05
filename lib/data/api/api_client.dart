import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;
  ApiClient([Dio? dio]) : _dio = dio ?? Dio(BaseOptions(connectTimeout: const Duration(seconds: 20)));

  Future<List<dynamic>> getJsonList(String url) async {
    final res = await _dio.get(url);
    if (res.statusCode == 200 && res.data is List) {
      return res.data as List<dynamic>;
    }
    return [];
  }
}
