// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ChatMessageDtoCWProxy {
  ChatMessageDto id(SnowflakeId id);

  ChatMessageDto guildChannelId(SnowflakeId guildChannelId);

  ChatMessageDto senderId(SnowflakeId senderId);

  ChatMessageDto content(String content);

  ChatMessageDto sendTime(DateTime sendTime);

  ChatMessageDto modifiedTime(DateTime? modifiedTime);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `ChatMessageDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ChatMessageDto(...).copyWith(id: 12, name: "My name")
  /// ```
  ChatMessageDto call({
    SnowflakeId id,
    SnowflakeId guildChannelId,
    SnowflakeId senderId,
    String content,
    DateTime sendTime,
    DateTime? modifiedTime,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfChatMessageDto.copyWith(...)` or call `instanceOfChatMessageDto.copyWith.fieldName(value)` for a single field.
class _$ChatMessageDtoCWProxyImpl implements _$ChatMessageDtoCWProxy {
  const _$ChatMessageDtoCWProxyImpl(this._value);

  final ChatMessageDto _value;

  @override
  ChatMessageDto id(SnowflakeId id) => call(id: id);

  @override
  ChatMessageDto guildChannelId(SnowflakeId guildChannelId) =>
      call(guildChannelId: guildChannelId);

  @override
  ChatMessageDto senderId(SnowflakeId senderId) => call(senderId: senderId);

  @override
  ChatMessageDto content(String content) => call(content: content);

  @override
  ChatMessageDto sendTime(DateTime sendTime) => call(sendTime: sendTime);

  @override
  ChatMessageDto modifiedTime(DateTime? modifiedTime) =>
      call(modifiedTime: modifiedTime);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `ChatMessageDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ChatMessageDto(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ChatMessageDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? guildChannelId = const $CopyWithPlaceholder(),
    Object? senderId = const $CopyWithPlaceholder(),
    Object? content = const $CopyWithPlaceholder(),
    Object? sendTime = const $CopyWithPlaceholder(),
    Object? modifiedTime = const $CopyWithPlaceholder(),
  }) {
    return ChatMessageDto(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as SnowflakeId,
      guildChannelId:
          guildChannelId == const $CopyWithPlaceholder() ||
              guildChannelId == null
          ? _value.guildChannelId
          // ignore: cast_nullable_to_non_nullable
          : guildChannelId as SnowflakeId,
      senderId: senderId == const $CopyWithPlaceholder() || senderId == null
          ? _value.senderId
          // ignore: cast_nullable_to_non_nullable
          : senderId as SnowflakeId,
      content: content == const $CopyWithPlaceholder() || content == null
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as String,
      sendTime: sendTime == const $CopyWithPlaceholder() || sendTime == null
          ? _value.sendTime
          // ignore: cast_nullable_to_non_nullable
          : sendTime as DateTime,
      modifiedTime: modifiedTime == const $CopyWithPlaceholder()
          ? _value.modifiedTime
          // ignore: cast_nullable_to_non_nullable
          : modifiedTime as DateTime?,
    );
  }
}

extension $ChatMessageDtoCopyWith on ChatMessageDto {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfChatMessageDto.copyWith(...)` or `instanceOfChatMessageDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ChatMessageDtoCWProxy get copyWith => _$ChatMessageDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMessageDto _$ChatMessageDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ChatMessageDto', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'guildChannelId',
          'senderId',
          'content',
          'sendTime',
        ],
      );
      final val = ChatMessageDto(
        id: $checkedConvert('id', (v) => SnowflakeId.fromJson(v)),
        guildChannelId: $checkedConvert(
          'guildChannelId',
          (v) => SnowflakeId.fromJson(v),
        ),
        senderId: $checkedConvert('senderId', (v) => SnowflakeId.fromJson(v)),
        content: $checkedConvert('content', (v) => v as String),
        sendTime: $checkedConvert(
          'sendTime',
          (v) => DateTime.parse(v as String),
        ),
        modifiedTime: $checkedConvert(
          'modifiedTime',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ChatMessageDtoToJson(ChatMessageDto instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'guildChannelId': instance.guildChannelId.toJson(),
      'senderId': instance.senderId.toJson(),
      'content': instance.content,
      'sendTime': instance.sendTime.toIso8601String(),
      'modifiedTime': ?instance.modifiedTime?.toIso8601String(),
    };
