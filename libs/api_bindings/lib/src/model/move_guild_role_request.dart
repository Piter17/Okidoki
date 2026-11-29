//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:snowflake_id/snowflake_id.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'move_guild_role_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MoveGuildRoleRequest {
  /// Returns a new [MoveGuildRoleRequest] instance.
  MoveGuildRoleRequest({required this.belowRoleId});

  @JsonKey(name: r'belowRoleId', required: true, includeIfNull: true)
  final SnowflakeId? belowRoleId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MoveGuildRoleRequest && other.belowRoleId == belowRoleId;

  @override
  int get hashCode => (belowRoleId == null ? 0 : belowRoleId.hashCode);

  factory MoveGuildRoleRequest.fromJson(Map<String, dynamic> json) =>
      _$MoveGuildRoleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MoveGuildRoleRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
