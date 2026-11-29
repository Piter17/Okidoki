// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_message_command.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DeleteMessageCommandCWProxy {
  DeleteMessageCommand channelId(String channelId);

  DeleteMessageCommand messageId(String messageId);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `DeleteMessageCommand(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DeleteMessageCommand(...).copyWith(id: 12, name: "My name")
  /// ```
  DeleteMessageCommand call({String channelId, String messageId});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfDeleteMessageCommand.copyWith(...)` or call `instanceOfDeleteMessageCommand.copyWith.fieldName(value)` for a single field.
class _$DeleteMessageCommandCWProxyImpl
    implements _$DeleteMessageCommandCWProxy {
  const _$DeleteMessageCommandCWProxyImpl(this._value);

  final DeleteMessageCommand _value;

  @override
  DeleteMessageCommand channelId(String channelId) =>
      call(channelId: channelId);

  @override
  DeleteMessageCommand messageId(String messageId) =>
      call(messageId: messageId);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `DeleteMessageCommand(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DeleteMessageCommand(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  DeleteMessageCommand call({
    Object? channelId = const $CopyWithPlaceholder(),
    Object? messageId = const $CopyWithPlaceholder(),
  }) {
    return DeleteMessageCommand(
      channelId: channelId == const $CopyWithPlaceholder() || channelId == null
          ? _value.channelId
          // ignore: cast_nullable_to_non_nullable
          : channelId as String,
      messageId: messageId == const $CopyWithPlaceholder() || messageId == null
          ? _value.messageId
          // ignore: cast_nullable_to_non_nullable
          : messageId as String,
    );
  }
}

extension $DeleteMessageCommandCopyWith on DeleteMessageCommand {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfDeleteMessageCommand.copyWith(...)` or `instanceOfDeleteMessageCommand.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DeleteMessageCommandCWProxy get copyWith =>
      _$DeleteMessageCommandCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteMessageCommand _$DeleteMessageCommandFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DeleteMessageCommand', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['channelId', 'messageId']);
  final val = DeleteMessageCommand(
    channelId: $checkedConvert('channelId', (v) => v as String),
    messageId: $checkedConvert('messageId', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$DeleteMessageCommandToJson(
  DeleteMessageCommand instance,
) => <String, dynamic>{
  'channelId': instance.channelId,
  'messageId': instance.messageId,
};
