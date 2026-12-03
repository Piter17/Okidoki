import 'package:api_bindings/json.dart';
import 'package:api_bindings/src/model/access_token_response.dart';
import 'package:snowflake_id/snowflake_id.dart';
import 'package:test/test.dart';

void main() {
  group('JsonConverter', () {
    test('decodes an explicitly configured type from scalar JSON', () {
      expect(
        JsonConverter.fromJson<SnowflakeId>('9223372036854775807'),
        SnowflakeId.fromJson('9223372036854775807'),
      );
      expect(
        JsonConverter.tryFromJson<SnowflakeId>(42),
        SnowflakeId.fromJson(42),
      );
      expect(
        () => JsonConverter.fromJson<SnowflakeId>('invalid'),
        throwsFormatException,
      );
    });

    test('retains existing decoders and unknown-type behavior', () {
      expect(JsonConverter.fromJson<String>(42), '42');
      expect(
        JsonConverter.tryFromJson<AccessTokenResponse>({
          'accessToken': 'token',
          'expiresIn': '60',
          'refreshToken': 'refresh',
        }),
        isA<AccessTokenResponse>(),
      );
      expect(JsonConverter.tryFromJson<int>(42), isNull);
      expect(() => JsonConverter.fromJson<int>(42), throwsStateError);
    });
  });
}
