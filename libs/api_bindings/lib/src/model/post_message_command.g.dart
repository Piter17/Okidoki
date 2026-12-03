// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_message_command.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostMessageCommandCWProxy {
  PostMessageCommand channelId(String channelId);

  PostMessageCommand content(String content);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `PostMessageCommand(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostMessageCommand(...).copyWith(id: 12, name: "My name")
  /// ```
  PostMessageCommand call({String channelId, String content});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostMessageCommand.copyWith(...)` or call `instanceOfPostMessageCommand.copyWith.fieldName(value)` for a single field.
class _$PostMessageCommandCWProxyImpl implements _$PostMessageCommandCWProxy {
  const _$PostMessageCommandCWProxyImpl(this._value);

  final PostMessageCommand _value;

  @override
  PostMessageCommand channelId(String channelId) => call(channelId: channelId);

  @override
  PostMessageCommand content(String content) => call(content: content);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `PostMessageCommand(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostMessageCommand(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostMessageCommand call({
    Object? channelId = const $CopyWithPlaceholder(),
    Object? content = const $CopyWithPlaceholder(),
  }) {
    return PostMessageCommand(
      channelId: channelId == const $CopyWithPlaceholder() || channelId == null
          ? _value.channelId
          // ignore: cast_nullable_to_non_nullable
          : channelId as String,
      content: content == const $CopyWithPlaceholder() || content == null
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as String,
    );
  }
}

extension $PostMessageCommandCopyWith on PostMessageCommand {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostMessageCommand.copyWith(...)` or `instanceOfPostMessageCommand.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostMessageCommandCWProxy get copyWith =>
      _$PostMessageCommandCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostMessageCommand _$PostMessageCommandFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PostMessageCommand', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['channelId', 'content']);
      final val = PostMessageCommand(
        channelId: $checkedConvert('channelId', (v) => v as String),
        content: $checkedConvert('content', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$PostMessageCommandToJson(PostMessageCommand instance) =>
    <String, dynamic>{
      'channelId': instance.channelId,
      'content': instance.content,
    };
