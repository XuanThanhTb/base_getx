import 'package:dio/dio.dart';

class DioHelper {
  /// Config default dio
  static Dio configApiDio({
    required Dio dio,
    required String baseUrl,
  }) {
    final BaseOptions options = BaseOptions(
        connectTimeout: const Duration(milliseconds: 60000),
        receiveTimeout: const Duration(milliseconds: 60000),
        baseUrl: baseUrl);
    dio.options = options;
    return dio;
  }
}
