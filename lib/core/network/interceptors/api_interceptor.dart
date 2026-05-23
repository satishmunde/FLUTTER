import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:template/core/storage/secure_storage.dart';

class ApiInterceptor extends Interceptor {
  final SecureStorageService _secureStorage;
  final Logger _logger;

  ApiInterceptor(this._secureStorage, this._logger);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    _logger.i('🌐 API REQUEST [${options.method}] => PATH: ${options.path}');
    
    // Attach authorization bearer token if available
    final token = await _secureStorage.getAuthToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _logger.i(
      '✅ API RESPONSE [${response.statusCode}] => PATH: ${response.requestOptions.path}',
    );
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.e(
      '❌ API ERROR [${err.response?.statusCode}] => PATH: ${err.requestOptions.path}\n'
      'Message: ${err.message}\n'
      'Response: ${err.response?.data}',
    );
    
    // Handle unauthorized status code globally (e.g. force logout, token expiry)
    if (err.response?.statusCode == 401) {
      _logger.w('Unauthorized request detected. Token may be expired.');
    }

    return super.onError(err, handler);
  }
}
