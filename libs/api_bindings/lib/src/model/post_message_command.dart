//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_message_command.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostMessageCommand {
  /// Returns a new [PostMessageCommand] instance.
  PostMessageCommand({required this.channelId, required this.content});

  @JsonKey(name: r'channelId', required: true, includeIfNull: false)
  final String channelId;

  @JsonKey(name: r'content', required: true, includeIfNull: false)
  final String content;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostMessageCommand &&
          other.channelId == channelId &&
          other.content == content;

  @override
  int get hashCode => channelId.hashCode + content.hashCode;

  factory PostMessageCommand.fromJson(Map<String, dynamic> json) =>
      _$PostMessageCommandFromJson(json);

  Map<String, dynamic> toJson() => _$PostMessageCommandToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
