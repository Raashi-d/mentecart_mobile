import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  // Convert a DioException into our clean ApiException
  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timed out. Check your network.',
        );

      case DioExceptionType.connectionError:
        return ApiException(
          message: 'Cannot connect to server. Check your IP and backend.',
        );

      case DioExceptionType.badResponse:
        // Server responded with an error status code
        final statusCode = error.response?.statusCode;
        // Try to get message from our API error shape { message: "..." }
        final message =
            error.response?.data['message'] ?? 'Something went wrong';
        return ApiException(message: message, statusCode: statusCode);

      default:
        return ApiException(message: 'Something went wrong. Try again.');
    }
  }

  @override
  String toString() => message;
}
