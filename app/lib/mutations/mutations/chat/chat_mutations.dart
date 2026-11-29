import 'package:api_bindings/api_bindings.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/mutations/mutations.dart';
import 'package:okidoki/utils/utils.dart';

class ChatMutations {
  static Mutation<ChatMessageDto> getSendMessage() =>
      Mutation<ChatMessageDto>();
  static MutationCallback<ChatMessageDto> sendMessageCb({
    required SnowflakeId channelId,
    required String content,
  }) =>
      (tsx) => tsx.callApi(
        (x) => x.getChannelApi().sendMessage(
          channelId: channelId,
          sendMessageRequest: SendMessageRequest(
            content: content,
          ),
        ),
        errorText: "Failed to send message to chat $channelId",
      );

  static Mutation<ChatMessageDto> getEditMessage() =>
      Mutation<ChatMessageDto>();
  static MutationCallback<ChatMessageDto> editMessageCb({
    required SnowflakeId messageId,
    required SnowflakeId channelId,
    required String content,
  }) =>
      (tsx) => tsx.callApi(
        (x) => x.getChannelApi().editMessage(
          channelId: channelId,
          editMessageRequest: EditMessageRequest(
            messageId: messageId,
            content: content,
          ),
        ),
        errorText: "Failed to edit message $messageId",
      );

  static Mutation<void> getDeleteMessage() => Mutation<void>();
  static MutationCallback<void> deleteMessageCb({
    required SnowflakeId channelId,
    required SnowflakeId messageId,
  }) =>
      (tsx) => tsx.callApi(
        (x) => x.getChannelApi().deleteMessage(
          channelId: channelId,
          deleteMessageRequest: DeleteMessageRequest(
            messageId: messageId,
          ),
        ),
        errorText: "Failed to delete message $messageId",
      );
}
