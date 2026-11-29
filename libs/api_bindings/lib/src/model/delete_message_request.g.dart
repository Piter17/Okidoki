// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_message_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DeleteMessageRequestCWProxy {
  DeleteMessageRequest messageId(SnowflakeId messageId);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `DeleteMessageRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DeleteMessageRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  DeleteMessageRequest call({SnowflakeId messageId});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfDeleteMessageRequest.copyWith(...)` or call `instanceOfDeleteMessageRequest.copyWith.fieldName(value)` for a single field.
class _$DeleteMessageRequestCWProxyImpl
    implements _$DeleteMessageRequestCWProxy {
  const _$DeleteMessageRequestCWProxyImpl(this._value);

  final DeleteMessageRequest _value;

  @override
  DeleteMessageRequest messageId(SnowflakeId messageId) =>
      call(messageId: messageId);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `DeleteMessageRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DeleteMessageRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  DeleteMessageRequest call({
    Object? messageId = const $CopyWithPlaceholder(),
  }) {
    return DeleteMessageRequest(
      messageId: messageId == const $CopyWithPlaceholder() || messageId == null
          ? _value.messageId
          // ignore: cast_nullable_to_non_nullable
          : messageId as SnowflakeId,
    );
  }
}

extension $DeleteMessageRequestCopyWith on DeleteMessageRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfDeleteMessageRequest.copyWith(...)` or `instanceOfDeleteMessageRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DeleteMessageRequestCWProxy get copyWith =>
      _$DeleteMessageRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteMessageRequest _$DeleteMessageRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DeleteMessageRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['messageId']);
  final val = DeleteMessageRequest(
    messageId: $checkedConvert('messageId', (v) => SnowflakeId.fromJson(v)),
  );
  return val;
});

Map<String, dynamic> _$DeleteMessageRequestToJson(
  DeleteMessageRequest instance,
) => <String, dynamic>{'messageId': instance.messageId.toJson()};
