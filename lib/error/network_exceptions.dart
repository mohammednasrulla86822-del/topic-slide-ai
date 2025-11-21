import 'package:dio/dio.dart';

class NetworkExceptions implements Exception {
  final String message;

  NetworkExceptions(this.message);

  static Exception handleDioError(DioException error) {
    // You can expand error handling as per your use case
    return NetworkExceptions(error.message ?? 'Network error');
  }
}
