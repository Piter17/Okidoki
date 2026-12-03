import 'package:dio/dio.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:okidoki/core/core.dart';

Duration? riverpodRetryPolicy(int retryCount, Object error) {
  if (retryCount >= 5) return null;
  if (error is ProviderException) return null;
  if (error is Error) return null;

  final cause = error is ApiException ? error.cause : error;
  if (cause is! DioException || !_isTransientDioError(cause)) return null;

  return Duration(milliseconds: 200 * (1 << retryCount));
}

bool _isTransientDioError(DioException error) {
  if (error.type case
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError) {
    return true;
  }

  if (error.type != DioExceptionType.badResponse) return false;
  final statusCode = error.response?.statusCode;
  return statusCode == 408 || statusCode == 429 || statusCode != null && statusCode >= 500;
}
