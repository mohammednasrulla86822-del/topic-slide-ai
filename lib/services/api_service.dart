import 'package:dio/dio.dart';
import '../config/constants/api_constants.dart';
import '../utils/logger.dart';
import '../error/network_exceptions.dart';
import 'local_storage_service.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(
            milliseconds: ApiConstants.connectionTimeout),
        receiveTimeout: const Duration(
            milliseconds: ApiConstants.receiveTimeout),
        headers: {
          ApiConstants.contentTypeHeader: ApiConstants.applicationJson,
          ApiConstants.acceptHeader: ApiConstants.applicationJson,
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Add authorization token if available
          final token = LocalStorageService.getString(
              ApiConstants.accessTokenKey);
          if (token != null) {
            options.headers[ApiConstants.authorizationHeader] =
            '${ApiConstants.bearerPrefix} $token';
          }

          AppLogger.apiRequest(
            options.method,
            options.uri.toString(),
            data: options.data,
          );

          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.apiResponse(
            response.statusCode ?? 0,
            response.requestOptions.uri.toString(),
            data: response.data,
          );

          return handler.next(response);
        },
        onError: (error, handler) {
          AppLogger.apiError(
            error.requestOptions.method,
            error.requestOptions.uri.toString(),
            error,
          );

          return handler.next(error);
        },
      ),
    );
  }

  // GET
  Future<Response<T>> get<T>(String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<T>(path, queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // POST
  Future<Response<T>> post<T>(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post<T>(path, data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // PUT
  Future<Response<T>> put<T>(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put<T>(path, data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // PATCH
  Future<Response<T>> patch<T>(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.patch<T>(path, data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // DELETE
  Future<Response<T>> delete<T>(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete<T>(path, data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // uploadFile
  Future<Response<T>> uploadFile<T>(String path, String filePath, {
    String fileKey = 'file',
    Map<String, dynamic>? data,
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final formData = FormData.fromMap({
        fileKey: await MultipartFile.fromFile(filePath),
        if (data != null) ...data,
      });
      final response = await _dio.post<T>(path, data: formData,
        onSendProgress: onSendProgress,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // downloadFile
  Future<Response> downloadFile(String url, String savePath, {
    ProgressCallback? onReceiveProgress, CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.download(
        url, savePath, onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,);
      return response;
    } on DioException catch (e) {
      throw NetworkExceptions.handleDioError(e);
    }
  }

  // Dio accessor
  Dio get dio => _dio;
}
