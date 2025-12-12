import 'package:dio/dio.dart';

class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, {this.statusCode});

  factory AppException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return AppException(
          'Connection timeout. Please try again.',
          statusCode: 408,
        );
      case DioExceptionType.badResponse:
        return AppException(
          error.response?.data['message'] ?? 'Server error occurred',
          statusCode: error.response?.statusCode,
        );
      case DioExceptionType.cancel:
        return AppException('Request was cancelled');
      default:
        return AppException('Network error. Please check your connection.');
    }
  }

  @override
  String toString() => message;
}
