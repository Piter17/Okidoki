// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_role_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GuildRoleDtoCWProxy {
  GuildRoleDto id(SnowflakeId id);

  GuildRoleDto guildId(SnowflakeId guildId);

  GuildRoleDto name(String name);

  GuildRoleDto isEveryone(bool? isEveryone);

  GuildRoleDto priority(int? priority);

  GuildRoleDto permissions(int? permissions);

  GuildRoleDto color(int? color);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `GuildRoleDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuildRoleDto(...).copyWith(id: 12, name: "My name")
  /// ```
  GuildRoleDto call({
    SnowflakeId id,
    SnowflakeId guildId,
    String name,
    bool? isEveryone,
    int? priority,
    int? permissions,
    int? color,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGuildRoleDto.copyWith(...)` or call `instanceOfGuildRoleDto.copyWith.fieldName(value)` for a single field.
class _$GuildRoleDtoCWProxyImpl implements _$GuildRoleDtoCWProxy {
  const _$GuildRoleDtoCWProxyImpl(this._value);

  final GuildRoleDto _value;

  @override
  GuildRoleDto id(SnowflakeId id) => call(id: id);

  @override
  GuildRoleDto guildId(SnowflakeId guildId) => call(guildId: guildId);

  @override
  GuildRoleDto name(String name) => call(name: name);

  @override
  GuildRoleDto isEveryone(bool? isEveryone) => call(isEveryone: isEveryone);

  @override
  GuildRoleDto priority(int? priority) => call(priority: priority);

  @override
  GuildRoleDto permissions(int? permissions) => call(permissions: permissions);

  @override
  GuildRoleDto color(int? color) => call(color: color);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `GuildRoleDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuildRoleDto(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GuildRoleDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? guildId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? isEveryone = const $CopyWithPlaceholder(),
    Object? priority = const $CopyWithPlaceholder(),
    Object? permissions = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
  }) {
    return GuildRoleDto(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as SnowflakeId,
      guildId: guildId == const $CopyWithPlaceholder() || guildId == null
          ? _value.guildId
          // ignore: cast_nullable_to_non_nullable
          : guildId as SnowflakeId,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      isEveryone: isEveryone == const $CopyWithPlaceholder()
          ? _value.isEveryone
          // ignore: cast_nullable_to_non_nullable
          : isEveryone as bool?,
      priority: priority == const $CopyWithPlaceholder()
          ? _value.priority
          // ignore: cast_nullable_to_non_nullable
          : priority as int?,
      permissions: permissions == const $CopyWithPlaceholder()
          ? _value.permissions
          // ignore: cast_nullable_to_non_nullable
          : permissions as int?,
      color: color == const $CopyWithPlaceholder()
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as int?,
    );
  }
}

extension $GuildRoleDtoCopyWith on GuildRoleDto {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGuildRoleDto.copyWith(...)` or `instanceOfGuildRoleDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GuildRoleDtoCWProxy get copyWith => _$GuildRoleDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildRoleDto _$GuildRoleDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GuildRoleDto', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'guildId', 'name']);
      final val = GuildRoleDto(
        id: $checkedConvert('id', (v) => SnowflakeId.fromJson(v)),
        guildId: $checkedConvert('guildId', (v) => SnowflakeId.fromJson(v)),
        name: $checkedConvert('name', (v) => v as String),
        isEveryone: $checkedConvert('isEveryone', (v) => v as bool?),
        priority: $checkedConvert('priority', (v) => (v as num?)?.toInt()),
        permissions: $checkedConvert(
          'permissions',
          (v) => (v as num?)?.toInt(),
        ),
        color: $checkedConvert('color', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$GuildRoleDtoToJson(GuildRoleDto instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'guildId': instance.guildId.toJson(),
      'name': instance.name,
      'isEveryone': ?instance.isEveryone,
      'priority': ?instance.priority,
      'permissions': ?instance.permissions,
      'color': ?instance.color,
    };
