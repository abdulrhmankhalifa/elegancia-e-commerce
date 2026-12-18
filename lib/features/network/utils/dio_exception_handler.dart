import 'package:dio/dio.dart';
import 'package:elegancia/features/network/utils/api_result.dart';

ApiResult<T> dioExceptionHandler<T>(dynamic e) {
  if (e is DioException) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout ||
          DioExceptionType.receiveTimeout ||
          DioExceptionType.connectionError ||
          DioExceptionType.sendTimeout:
        return ErrorApiResult(error: NetworkError());
      case DioExceptionType.badResponse:
        return ErrorApiResult(
          error: ServerError(message: e.response?.data['message']),
        );
      default:
        return ErrorApiResult(error: ServerError());
    }
  }
  return ErrorApiResult(error: ServerError(message: e?.toString()));
}
