//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:snowflake_id/snowflake_id.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'guild_role_dto.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GuildRoleDto {
  /// Returns a new [GuildRoleDto] instance.
  GuildRoleDto({
    required this.id,

    required this.guildId,

    required this.name,

    this.isEveryone,

    this.priority,

    this.permissions,

    this.color,
  });

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final SnowflakeId id;

  @JsonKey(name: r'guildId', required: true, includeIfNull: false)
  final SnowflakeId guildId;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'isEveryone', required: false, includeIfNull: false)
  final bool? isEveryone;

  @JsonKey(name: r'priority', required: false, includeIfNull: false)
  final int? priority;

  @JsonKey(name: r'permissions', required: false, includeIfNull: false)
  final int? permissions;

  @JsonKey(name: r'color', required: false, includeIfNull: false)
  final int? color;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GuildRoleDto &&
          other.id == id &&
          other.guildId == guildId &&
          other.name == name &&
          other.isEveryone == isEveryone &&
          other.priority == priority &&
          other.permissions == permissions &&
          other.color == color;

  @override
  int get hashCode =>
      id.hashCode +
      guildId.hashCode +
      name.hashCode +
      isEveryone.hashCode +
      priority.hashCode +
      permissions.hashCode +
      (color == null ? 0 : color.hashCode);

  factory GuildRoleDto.fromJson(Map<String, dynamic> json) =>
      _$GuildRoleDtoFromJson(json);

  Map<String, dynamic> toJson() => _$GuildRoleDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
