import 'package:snowflake_id/snowflake_id.dart';
import 'package:test/test.dart';

void main() {
  test('calculate', () {
    final id = SnowflakeId.fromJson('1570528485154729984');
    expect(id.toJson(), '1570528485154729984');
    // String a = id;
  });
}
