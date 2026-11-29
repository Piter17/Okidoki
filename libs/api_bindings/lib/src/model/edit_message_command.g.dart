// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_message_command.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EditMessageCommandCWProxy {
  EditMessageCommand channelId(String channelId);

  EditMessageCommand messageId(String messageId);

  EditMessageCommand content(String content);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `EditMessageCommand(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EditMessageCommand(...).copyWith(id: 12, name: "My name")
  /// ```
  EditMessageCommand call({String channelId, String messageId, String content});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEditMessageCommand.copyWith(...)` or call `instanceOfEditMessageCommand.copyWith.fieldName(value)` for a single field.
class _$EditMessageCommandCWProxyImpl implements _$EditMessageCommandCWProxy {
  const _$EditMessageCommandCWProxyImpl(this._value);

  final EditMessageCommand _value;

  @override
  EditMessageCommand channelId(String channelId) => call(channelId: channelId);

  @override
  EditMessageCommand messageId(String messageId) => call(messageId: messageId);

  @override
  EditMessageCommand content(String content) => call(content: content);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `EditMessageCommand(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EditMessageCommand(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EditMessageCommand call({
    Object? channelId = const $CopyWithPlaceholder(),
    Object? messageId = const $CopyWithPlaceholder(),
    Object? content = const $CopyWithPlaceholder(),
  }) {
    return EditMessageCommand(
      channelId: channelId == const $CopyWithPlaceholder() || channelId == null
          ? _value.channelId
          // ignore: cast_nullable_to_non_nullable
          : channelId as String,
      messageId: messageId == const $CopyWithPlaceholder() || messageId == null
          ? _value.messageId
          // ignore: cast_nullable_to_non_nullable
          : messageId as String,
      content: content == const $CopyWithPlaceholder() || content == null
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as String,
    );
  }
}

extension $EditMessageCommandCopyWith on EditMessageCommand {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEditMessageCommand.copyWith(...)` or `instanceOfEditMessageCommand.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EditMessageCommandCWProxy get copyWith =>
      _$EditMessageCommandCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditMessageCommand _$EditMessageCommandFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EditMessageCommand', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['channelId', 'messageId', 'content'],
      );
      final val = EditMessageCommand(
        channelId: $checkedConvert('channelId', (v) => v as String),
        messageId: $checkedConvert('messageId', (v) => v as String),
        content: $checkedConvert('content', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$EditMessageCommandToJson(EditMessageCommand instance) =>
    <String, dynamic>{
      'channelId': instance.channelId,
      'messageId': instance.messageId,
      'content': instance.content,
    };
