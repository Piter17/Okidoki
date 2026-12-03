// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$IdentityDtoCWProxy {
  IdentityDto userId(SnowflakeId userId);

  IdentityDto email(String? email);

  IdentityDto isEmailConfirmed(bool isEmailConfirmed);

  IdentityDto roles(List<ApplicationRole> roles);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `IdentityDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// IdentityDto(...).copyWith(id: 12, name: "My name")
  /// ```
  IdentityDto call({
    SnowflakeId userId,
    String? email,
    bool isEmailConfirmed,
    List<ApplicationRole> roles,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfIdentityDto.copyWith(...)` or call `instanceOfIdentityDto.copyWith.fieldName(value)` for a single field.
class _$IdentityDtoCWProxyImpl implements _$IdentityDtoCWProxy {
  const _$IdentityDtoCWProxyImpl(this._value);

  final IdentityDto _value;

  @override
  IdentityDto userId(SnowflakeId userId) => call(userId: userId);

  @override
  IdentityDto email(String? email) => call(email: email);

  @override
  IdentityDto isEmailConfirmed(bool isEmailConfirmed) =>
      call(isEmailConfirmed: isEmailConfirmed);

  @override
  IdentityDto roles(List<ApplicationRole> roles) => call(roles: roles);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `IdentityDto(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// IdentityDto(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  IdentityDto call({
    Object? userId = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? isEmailConfirmed = const $CopyWithPlaceholder(),
    Object? roles = const $CopyWithPlaceholder(),
  }) {
    return IdentityDto(
      userId: userId == const $CopyWithPlaceholder() || userId == null
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as SnowflakeId,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      isEmailConfirmed:
          isEmailConfirmed == const $CopyWithPlaceholder() ||
              isEmailConfirmed == null
          ? _value.isEmailConfirmed
          // ignore: cast_nullable_to_non_nullable
          : isEmailConfirmed as bool,
      roles: roles == const $CopyWithPlaceholder() || roles == null
          ? _value.roles
          // ignore: cast_nullable_to_non_nullable
          : roles as List<ApplicationRole>,
    );
  }
}

extension $IdentityDtoCopyWith on IdentityDto {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfIdentityDto.copyWith(...)` or `instanceOfIdentityDto.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$IdentityDtoCWProxy get copyWith => _$IdentityDtoCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdentityDto _$IdentityDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('IdentityDto', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['userId', 'isEmailConfirmed', 'roles'],
      );
      final val = IdentityDto(
        userId: $checkedConvert('userId', (v) => SnowflakeId.fromJson(v)),
        email: $checkedConvert('email', (v) => v as String?),
        isEmailConfirmed: $checkedConvert('isEmailConfirmed', (v) => v as bool),
        roles: $checkedConvert(
          'roles',
          (v) => (v as List<dynamic>)
              .map((e) => ApplicationRole.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$IdentityDtoToJson(IdentityDto instance) =>
    <String, dynamic>{
      'userId': instance.userId.toJson(),
      'email': ?instance.email,
      'isEmailConfirmed': instance.isEmailConfirmed,
      'roles': instance.roles.map((e) => e.toJson()).toList(),
    };
