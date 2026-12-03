//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'edit_message_command.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EditMessageCommand {
  /// Returns a new [EditMessageCommand] instance.
  EditMessageCommand({
    required this.channelId,

    required this.messageId,

    required this.content,
  });

  @JsonKey(name: r'channelId', required: true, includeIfNull: false)
  final String channelId;

  @JsonKey(name: r'messageId', required: true, includeIfNull: false)
  final String messageId;

  @JsonKey(name: r'content', required: true, includeIfNull: false)
  final String content;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditMessageCommand &&
          other.channelId == channelId &&
          other.messageId == messageId &&
          other.content == content;

  @override
  int get hashCode =>
      channelId.hashCode + messageId.hashCode + content.hashCode;

  factory EditMessageCommand.fromJson(Map<String, dynamic> json) =>
      _$EditMessageCommandFromJson(json);

  Map<String, dynamic> toJson() => _$EditMessageCommandToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
