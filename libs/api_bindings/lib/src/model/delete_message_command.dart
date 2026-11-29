//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'delete_message_command.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DeleteMessageCommand {
  /// Returns a new [DeleteMessageCommand] instance.
  DeleteMessageCommand({required this.channelId, required this.messageId});

  @JsonKey(name: r'channelId', required: true, includeIfNull: false)
  final String channelId;

  @JsonKey(name: r'messageId', required: true, includeIfNull: false)
  final String messageId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeleteMessageCommand &&
          other.channelId == channelId &&
          other.messageId == messageId;

  @override
  int get hashCode => channelId.hashCode + messageId.hashCode;

  factory DeleteMessageCommand.fromJson(Map<String, dynamic> json) =>
      _$DeleteMessageCommandFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteMessageCommandToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
