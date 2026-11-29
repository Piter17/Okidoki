//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:snowflake_id/snowflake_id.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'edit_message_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EditMessageRequest {
  /// Returns a new [EditMessageRequest] instance.
  EditMessageRequest({required this.messageId, required this.content});

  @JsonKey(name: r'messageId', required: true, includeIfNull: false)
  final SnowflakeId messageId;

  @JsonKey(name: r'content', required: true, includeIfNull: false)
  final String content;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditMessageRequest &&
          other.messageId == messageId &&
          other.content == content;

  @override
  int get hashCode => messageId.hashCode + content.hashCode;

  factory EditMessageRequest.fromJson(Map<String, dynamic> json) =>
      _$EditMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$EditMessageRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
