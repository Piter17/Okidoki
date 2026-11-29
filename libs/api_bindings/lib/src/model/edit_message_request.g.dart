// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_message_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EditMessageRequestCWProxy {
  EditMessageRequest messageId(SnowflakeId messageId);

  EditMessageRequest content(String content);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `EditMessageRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EditMessageRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  EditMessageRequest call({SnowflakeId messageId, String content});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEditMessageRequest.copyWith(...)` or call `instanceOfEditMessageRequest.copyWith.fieldName(value)` for a single field.
class _$EditMessageRequestCWProxyImpl implements _$EditMessageRequestCWProxy {
  const _$EditMessageRequestCWProxyImpl(this._value);

  final EditMessageRequest _value;

  @override
  EditMessageRequest messageId(SnowflakeId messageId) =>
      call(messageId: messageId);

  @override
  EditMessageRequest content(String content) => call(content: content);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `EditMessageRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EditMessageRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EditMessageRequest call({
    Object? messageId = const $CopyWithPlaceholder(),
    Object? content = const $CopyWithPlaceholder(),
  }) {
    return EditMessageRequest(
      messageId: messageId == const $CopyWithPlaceholder() || messageId == null
          ? _value.messageId
          // ignore: cast_nullable_to_non_nullable
          : messageId as SnowflakeId,
      content: content == const $CopyWithPlaceholder() || content == null
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as String,
    );
  }
}

extension $EditMessageRequestCopyWith on EditMessageRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEditMessageRequest.copyWith(...)` or `instanceOfEditMessageRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EditMessageRequestCWProxy get copyWith =>
      _$EditMessageRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditMessageRequest _$EditMessageRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EditMessageRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['messageId', 'content']);
      final val = EditMessageRequest(
        messageId: $checkedConvert('messageId', (v) => SnowflakeId.fromJson(v)),
        content: $checkedConvert('content', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$EditMessageRequestToJson(EditMessageRequest instance) =>
    <String, dynamic>{
      'messageId': instance.messageId.toJson(),
      'content': instance.content,
    };
