import 'package:dio/dio.dart';
import '../storage/token_manager.dart';
import 'api_constants.dart';

class ApiInterceptor extends Interceptor {
  final TokenManager tokenManager;

  ApiInterceptor(this.tokenManager);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await tokenManager.getAccessToken();
    
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = ApiConstants.accept;
    
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // 1. Handle Refresh Token / Unauthorized
    if (err.response?.statusCode == 401) {
      // TODO: Implement actual refresh token logic here if supported by backend
      // bool refreshed = await _refreshToken();
      // if (refreshed) {
      //   return handler.resolve(await Dio().fetch(err.requestOptions));
      // }
    }

    // 2. Basic retry mechanism for timeout or connection error (only retry GET requests)
    if (_shouldRetry(err) && err.requestOptions.method == 'GET') {
      try {
        final retryAttempt = err.requestOptions.extra['retry_attempt'] ?? 0;
        if (retryAttempt < 2) {
          err.requestOptions.extra['retry_attempt'] = retryAttempt + 1;
          
          // Wait before retry
          await Future.delayed(const Duration(seconds: 2));
          
          // Use a new Dio instance or the same instance to retry
          final dio = Dio();
          dio.interceptors.add(ApiInterceptor(tokenManager));
          
          final response = await dio.fetch(err.requestOptions);
          return handler.resolve(response);
        }
      } catch (e) {
        // Fallback to error
      }
    }
    
    handler.next(err);
  }

  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
           err.type == DioExceptionType.sendTimeout ||
           err.type == DioExceptionType.receiveTimeout ||
           err.type == DioExceptionType.connectionError;
  }
}
