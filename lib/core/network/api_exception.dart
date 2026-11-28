import 'package:dio/dio.dart';

/// Network ki har ghalti ko ek saaf Roman Urdu message mein badal deta hai.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException('Internet slow hai, dobara koshish karein');
      case DioExceptionType.connectionError:
        return const ApiException('Internet nahi hai');
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        if (code == 404) {
          return ApiException('Data file nahi mili (404)', statusCode: code);
        }
        return ApiException('Server ka masla ($code)', statusCode: code);
      default:
        return const ApiException('Kuch gadbad ho gayi');
    }
  }

  @override
  String toString() => message;
}
