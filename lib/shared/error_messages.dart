import 'package:dio/dio.dart';

String networkErrorMessage(Object error, {String? badRequestMessage}) {
  if (error is DioException) {
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return 'No connection. Check your internet and try again.';
    }
    final status = error.response?.statusCode;
    if (badRequestMessage != null && (status == 400 || status == 401)) {
      return badRequestMessage;
    }
    if (status != null && status >= 500) return 'Server error. Try again later.';
  }
  return 'Something went wrong. Try again.';
}