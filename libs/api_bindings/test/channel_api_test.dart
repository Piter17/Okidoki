import 'package:test/test.dart';
import 'package:api_bindings/api_bindings.dart';

/// tests for ChannelApi
void main() {
  final instance = ApiBindings().getChannelApi();

  group(ChannelApi, () {
    //Future deleteMessage(int channelId, DeleteMessageCommand deleteMessageCommand) async
    test('test deleteMessage', () async {
      // TODO
    });

    //Future<ChatMessageDto> editMessage(int channelId, EditMessageCommand editMessageCommand) async
    test('test editMessage', () async {
      // TODO
    });

    //Future<List<ChatMessageDto>> getMessages(String channelId, { String cursor, QueryDirection direction }) async
    test('test getMessages', () async {
      // TODO
    });

    //Future<ChatMessageDto> sendMessage(int channelId, PostMessageCommand postMessageCommand) async
    test('test sendMessage', () async {
      // TODO
    });
  });
}
