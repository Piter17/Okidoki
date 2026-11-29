// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_profile_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GuildProfileDtoCWProxy {
  GuildProfileDto id(SnowflakeId id);

  GuildProfileDto name(String name);

  GuildProfileDto mainChannelId(SnowflakeId? mainChannelId);

  GuildProfileDto image(String? image);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `GuildProfileDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuildProfileDto(...).copyWith(id: 12, name: "My name")
  /// ```
  GuildProfileDto call({
    SnowflakeId id,
    String name,
    SnowflakeId? mainChannelId,
    String? image,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGuildProfileDto.copyWith(...)` or call `instanceOfGuildProfileDto.copyWith.fieldName(value)` for a single field.
class _$GuildProfileDtoCWProxyImpl implements _$GuildProfileDtoCWProxy {
  const _$GuildProfileDtoCWProxyImpl(this._value);

  final GuildProfileDto _value;

  @override
  GuildProfileDto id(SnowflakeId id) => call(id: id);

  @override
  GuildProfileDto name(String name) => call(name: name);

  @override
  GuildProfileDto mainChannelId(SnowflakeId? mainChannelId) =>
      call(mainChannelId: mainChannelId);

  @override
  GuildProfileDto image(String? image) => call(image: image);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `GuildProfileDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuildProfileDto(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GuildProfileDto call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? mainChannelId = const $CopyWithPlaceholder(),
    Object? image = const $CopyWithPlaceholder(),
  }) {
    return GuildProfileDto(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as SnowflakeId,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      mainChannelId: mainChannelId == const $CopyWithPlaceholder()
          ? _value.mainChannelId
          // ignore: cast_nullable_to_non_nullable
          : mainChannelId as SnowflakeId?,
      image: image == const $CopyWithPlaceholder()
          ? _value.image
          // ignore: cast_nullable_to_non_nullable
          : image as String?,
    );
  }
}

extension $GuildProfileDtoCopyWith on GuildProfileDto {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGuildProfileDto.copyWith(...)` or `instanceOfGuildProfileDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GuildProfileDtoCWProxy get copyWith => _$GuildProfileDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildProfileDto _$GuildProfileDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GuildProfileDto', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'name']);
      final val = GuildProfileDto(
        id: $checkedConvert('id', (v) => SnowflakeId.fromJson(v)),
        name: $checkedConvert('name', (v) => v as String),
        mainChannelId: $checkedConvert(
          'mainChannelId',
          (v) => v == null ? null : SnowflakeId.fromJson(v),
        ),
        image: $checkedConvert('image', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$GuildProfileDtoToJson(GuildProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id.toJson(),
      'name': instance.name,
      'mainChannelId': ?instance.mainChannelId?.toJson(),
      'image': ?instance.image,
    };
