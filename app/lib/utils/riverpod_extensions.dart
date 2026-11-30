import 'dart:async';

import 'package:api_bindings/api_bindings.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/experimental/mutation.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:okidoki/utils/utils.dart';

extension RiverpodX on Ref {
  Ref cacheFor(Duration duration) {
    final link = keepAlive();
    final timer = Timer(duration, link.close);
    onDispose(timer.cancel);
    return this;
  }

  Future<R> callApi<R>(
    Future<Response<R>> Function(ApiBindings api, CancelToken ct) f, {
    String errorTitle = 'API request failed',
    bool authenticated = true,
  }) {
    final api = read(httpClientProvider(authenticated: authenticated))
        .requireValue;
    final ct = CancelToken();
    onDispose(ct.cancel);
    return _executeApiRequest(f(api, ct), errorTitle: errorTitle);
  }
}

extension TransactionMutationX on MutationTransaction {
  Future<R> callApiWithError<R, E>(
    Future<Response<R>> Function(ApiBindings api) f, {
    required String errorTitle,
    required String? Function(E error) getError,
    bool authenticated = true,
  }) {
    final api = get(httpClientProvider(authenticated: authenticated))
        .requireValue;
    return _executeApiRequest(
      f(api),
      errorTitle: errorTitle,
      errorMessage: (error) => tryDeserialize<E>(error.response?.data).fold(
        getError,
        (_) => null,
      ),
    );
  }

  Future<R> callApi<R>(
    Future<Response<R>> Function(ApiBindings api) f, {
    String errorTitle = 'API request failed',
    bool authenticated = true,
  }) {
    final api = get(httpClientProvider(authenticated: authenticated))
        .requireValue;
    return _executeApiRequest(f(api), errorTitle: errorTitle);
  }
}

Future<R> _executeApiRequest<R>(
  Future<Response<R>> request, {
  required String errorTitle,
  String? Function(DioException error)? errorMessage,
}) async {
  late final Response<R> response;
  try {
    response = await request;
  } on DioException catch (error, stackTrace) {
    final message =
        errorMessage?.call(error) ??
        error.message ??
        'The server did not return a successful response.';
    Error.throwWithStackTrace(
      ApiException(
        errorTitle,
        message,
        cause: error,
        stackTrace: stackTrace,
      ),
      stackTrace,
    );
  }

  if (!response.isSuccess) {
    final statusCode = response.statusCode;
    final error = statusCode == null
        ? DioException(
            requestOptions: response.requestOptions,
            response: response,
            error: 'Response did not include an HTTP status code.',
          )
        : DioException.badResponse(
            statusCode: statusCode,
            requestOptions: response.requestOptions,
            response: response,
          );
    Error.throwWithStackTrace(
      ApiException(
        errorTitle,
        statusCode == null
            ? 'The server returned a response without an HTTP status.'
            : 'The server returned status $statusCode.',
        cause: error,
        stackTrace: StackTrace.current,
      ),
      StackTrace.current,
    );
  }

  final data = response.data;
  if (data is R) return data;

  final error = StateError(
    'Successful API response did not contain the expected $R value.',
  );
  Error.throwWithStackTrace(
    ApiException(
      errorTitle,
      error.message,
      cause: error,
      stackTrace: StackTrace.current,
    ),
    StackTrace.current,
  );
}
