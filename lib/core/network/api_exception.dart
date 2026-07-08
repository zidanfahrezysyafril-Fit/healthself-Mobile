import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  factory ApiException.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('Connection timed out. Please check your internet connection.');
      case DioExceptionType.badResponse:
        final statusCode = dioError.response?.statusCode;
        final responseData = dioError.response?.data;
        
        String errorMsg = 'An unexpected error occurred. (Status: $statusCode, Type: ${dioError.type}, Data: $responseData)';
        if (responseData is Map<String, dynamic> && responseData.containsKey('message')) {
          errorMsg = responseData['message'];
        }

        switch (statusCode) {
          case 401:
            final msg = errorMsg != 'An unexpected error occurred.' ? errorMsg : 'Unauthorized. Please login again.';
            return ApiException(msg, statusCode: statusCode);
          case 403:
            return ApiException('Forbidden. You do not have access to this resource.', statusCode: statusCode);
          case 404:
            return ApiException('Resource not found.', statusCode: statusCode);
          case 422:
            if (responseData is Map<String, dynamic> && responseData.containsKey('errors')) {
              final errors = responseData['errors'] as Map<String, dynamic>;
              if (errors.isNotEmpty) {
                final firstError = errors.values.first;
                if (firstError is List && firstError.isNotEmpty) {
                  errorMsg = firstError.first;
                }
              }
            }
            return ApiException(errorMsg, statusCode: statusCode);
          case 500:
            return ApiException('Internal server error. Please try again later.', statusCode: statusCode);
          default:
            return ApiException(errorMsg, statusCode: statusCode);
        }
      case DioExceptionType.connectionError:
        return ApiException('No internet connection.');
      default:
        return ApiException('Something went wrong. Please try again.');
    }
  }

  @override
  String toString() => message;
}
