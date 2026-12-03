//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';

import 'package:api_bindings/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:api_bindings/src/model/audit_log_entry.dart';
import 'package:api_bindings/src/model/audit_log_outcome.dart';

class AdminAuditApi {
  final Dio _dio;

  const AdminAuditApi(this._dio);

  /// query
  ///
  ///
  /// Parameters:
  /// * [actorId]
  /// * [action]
  /// * [targetKind]
  /// * [targetId]
  /// * [outcome]
  /// * [from]
  /// * [to]
  /// * [beforeId]
  /// * [limit]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [List<AuditLogEntry>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<AuditLogEntry>>> query({
    String? actorId,
    String? action,
    String? targetKind,
    String? targetId,
    AuditLogOutcome? outcome,
    DateTime? from,
    DateTime? to,
    String? beforeId,
    int? limit,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/admin/audit';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {'type': 'http', 'scheme': 'bearer', 'name': 'Bearer'},
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (actorId != null) r'ActorId': actorId,
      if (action != null) r'Action': action,
      if (targetKind != null) r'TargetKind': targetKind,
      if (targetId != null) r'TargetId': targetId,
      if (outcome != null) r'Outcome': outcome,
      if (from != null) r'From': from,
      if (to != null) r'To': to,
      if (beforeId != null) r'BeforeId': beforeId,
      if (limit != null) r'Limit': limit,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    List<AuditLogEntry>? _responseData;

    try {
      final rawData = _response.data;
      _responseData = rawData == null
          ? null
          : deserialize<List<AuditLogEntry>, AuditLogEntry>(
              rawData,
              'List<AuditLogEntry>',
              growable: true,
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<AuditLogEntry>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }
}
