//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:snowflake_id/snowflake_id.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'delete_message_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DeleteMessageRequest {
  /// Returns a new [DeleteMessageRequest] instance.
  DeleteMessageRequest({required this.messageId});

  @JsonKey(name: r'messageId', required: true, includeIfNull: false)
  final SnowflakeId messageId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeleteMessageRequest && other.messageId == messageId;

  @override
  int get hashCode => messageId.hashCode;

  factory DeleteMessageRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteMessageRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
