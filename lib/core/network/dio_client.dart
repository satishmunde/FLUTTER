import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:template/core/errors/failures.dart';
import 'package:template/core/network/api_result.dart';
import 'package:template/core/network/interceptors/api_interceptor.dart';
import 'package:template/core/storage/secure_storage.dart';

class DioClient {
  final Dio _dio;
  final Logger _logger;

  DioClient({
    required String baseUrl,
    required SecureStorageService secureStorage,
    required Logger logger,
    Dio? dio,
  })  : _logger = logger,
        _dio = dio ?? Dio() {
    _dio
      ..options.baseUrl = baseUrl
      ..options.connectTimeout = const Duration(seconds: 15)
      ..options.receiveTimeout = const Duration(seconds: 15)
      ..options.sendTimeout = const Duration(seconds: 15)
      ..interceptors.add(ApiInterceptor(secureStorage, _logger));
  }

  /// Perform secure GET request and format the response/errors.
  Future<ApiResult<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return ApiResult.success(response.data as T);
    } on DioException catch (e) {
      return ApiResult.failure(_handleDioException(e));
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }

  /// Perform secure POST request and format the response/errors.
  Future<ApiResult<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return ApiResult.success(response.data as T);
    } on DioException catch (e) {
      return ApiResult.failure(_handleDioException(e));
    } catch (e) {
      return ApiResult.failure(ServerFailure(e.toString()));
    }
  }

  /// Map standard DioException to a subclass of Failure.
  Failure _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure('Network connection timed out.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        String errorMessage = 'A server error occurred.';
        
        if (responseData is Map<String, dynamic> && responseData.containsKey('message')) {
          errorMessage = responseData['message'] as String;
        } else if (responseData is Map<String, dynamic> && responseData.containsKey('error')) {
          errorMessage = responseData['error'] as String;
        } else if (error.message != null) {
          errorMessage = error.message!;
        }

        return ServerFailure(errorMessage, code: statusCode?.toString());
      case DioExceptionType.cancel:
        return const ServerFailure('Request was cancelled.');
      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection. Please check your network.');
      default:
        return ServerFailure(error.message ?? 'An unexpected network error occurred.');
    }
  }
}
