import 'package:build/build.dart';
import 'package:json_convert_gen/json_decoder_options.dart';
import 'package:test/test.dart';

void main() {
  group('additional_types', () {
    test('accepts package URIs and normalizes package:/ notation', () {
      final options = JsonDecoderOptions.from(
        BuilderOptions({
          'additional_types': [
            'package:/snowflake_id/snowflake_id.dart:SnowflakeId',
            'package:snowflake_id/id.dart:SnowflakeId',
          ],
        }),
      );
      expect(options.additionalTypes, [
        (uri: 'package:snowflake_id/snowflake_id.dart', name: 'SnowflakeId'),
        (uri: 'package:snowflake_id/id.dart', name: 'SnowflakeId'),
      ]);
    });

    test('rejects invalid options rather than silently ignoring them', () {
      for (final value in [
        'not a list',
        [42],
        ['package:snowflake_id/id.dart'],
        ['package:snowflake_id/id.dart:_Private'],
        ['package:snowflake_id/../id.dart:SnowflakeId'],
      ]) {
        expect(
          () => JsonDecoderOptions.from(
            BuilderOptions({'additional_types': value}),
          ),
          throwsArgumentError,
        );
      }
    });
  });
}
