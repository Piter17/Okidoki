import 'package:api_bindings/api_bindings.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:snowflake_id/snowflake_id.dart';
import 'package:test/test.dart';

void main() {
  group('ChatMessageDto Snowflake IDs', () {
    test('reads strings and safe integers and writes strings', () {
      final dto = ChatMessageDto.fromJson({
        'id': '9223372036854775807',
        'guildChannelId': 42,
        'senderId': '123',
        'content': 'hello',
        'sendTime': '2026-01-01T00:00:00Z',
      });

      expect(dto.id, SnowflakeId.fromJson('9223372036854775807'));
      expect(dto.guildChannelId, SnowflakeId.fromJson(42));
      expect(dto.senderId, SnowflakeId.fromJson('123'));
      expect(dto.toJson(), containsPair('id', '9223372036854775807'));
      expect(dto.toJson(), containsPair('guildChannelId', '42'));
      expect(dto.toJson(), containsPair('senderId', '123'));
    });

    test('rejects unsafe integer IDs', () {
      expect(
        () => ChatMessageDto.fromJson({
          'id': 9007199254740992,
          'guildChannelId': 42,
          'senderId': 123,
          'content': 'hello',
          'sendTime': '2026-01-01T00:00:00Z',
        }),
        throwsA(
          isA<CheckedFromJsonException>()
              .having((error) => error.key, 'key', 'id')
              .having(
                (error) => error.innerError,
                'innerError',
                isA<FormatException>(),
              ),
        ),
      );
    });
  });
}
