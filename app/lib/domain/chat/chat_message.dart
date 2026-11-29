import 'package:api_bindings/api_bindings.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:okidoki/domain/domain.dart';

part 'chat_message.freezed.dart';

@freezed
sealed class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required SnowflakeId id,
    required SnowflakeId senderId,
    required SnowflakeId chatId,
    required String content,
    required DateTime sent,
    DateTime? modified,
  }) = ChatMessageImpl;
  const factory ChatMessage.skeleton({
    required SnowflakeId id,
    required SnowflakeId senderId,
    required SnowflakeId chatId,
    required String content,
    required DateTime sent,
    DateTime? modified,
  }) = ChatMessageSkeleton;

  static ChatMessage fromDto(ChatMessageDto dto) {
    return ChatMessage(
      id: dto.id,
      senderId: dto.senderId,
      chatId: dto.guildChannelId,
      content: dto.content,
      sent: dto.sendTime.toLocal(),
      modified: dto.modifiedTime?.toLocal(),
    );
  }

  static ChatMessage fake(int seed) {
    return _items[seed % _items.length];
  }

  static final _items = List.generate(10, (index) => ChatMessage.fake(index));
}
