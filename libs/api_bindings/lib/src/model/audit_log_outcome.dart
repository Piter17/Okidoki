//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum AuditLogOutcome {
  @JsonValue(r'Succeeded')
  succeeded(r'Succeeded'),
  @JsonValue(r'Denied')
  denied(r'Denied'),
  @JsonValue(r'Failed')
  failed(r'Failed'),
  @JsonValue(r'Canceled')
  canceled(r'Canceled'),
  @JsonValue(r'Invalid')
  invalid(r'Invalid');

  const AuditLogOutcome(this.value);

  final String value;

  @override
  String toString() => value;
}
