// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_role.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApplicationRoleCWProxy {
  ApplicationRole id(String? id);

  ApplicationRole name(String? name);

  ApplicationRole normalizedName(String? normalizedName);

  ApplicationRole concurrencyStamp(String? concurrencyStamp);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `ApplicationRole(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplicationRole(...).copyWith(id: 12, name: "My name")
  /// ```
  ApplicationRole call({
    String? id,
    String? name,
    String? normalizedName,
    String? concurrencyStamp,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfApplicationRole.copyWith(...)` or call `instanceOfApplicationRole.copyWith.fieldName(value)` for a single field.
class _$ApplicationRoleCWProxyImpl implements _$ApplicationRoleCWProxy {
  const _$ApplicationRoleCWProxyImpl(this._value);

  final ApplicationRole _value;

  @override
  ApplicationRole id(String? id) => call(id: id);

  @override
  ApplicationRole name(String? name) => call(name: name);

  @override
  ApplicationRole normalizedName(String? normalizedName) =>
      call(normalizedName: normalizedName);

  @override
  ApplicationRole concurrencyStamp(String? concurrencyStamp) =>
      call(concurrencyStamp: concurrencyStamp);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `ApplicationRole(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplicationRole(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ApplicationRole call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? normalizedName = const $CopyWithPlaceholder(),
    Object? concurrencyStamp = const $CopyWithPlaceholder(),
  }) {
    return ApplicationRole(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      normalizedName: normalizedName == const $CopyWithPlaceholder()
          ? _value.normalizedName
          // ignore: cast_nullable_to_non_nullable
          : normalizedName as String?,
      concurrencyStamp: concurrencyStamp == const $CopyWithPlaceholder()
          ? _value.concurrencyStamp
          // ignore: cast_nullable_to_non_nullable
          : concurrencyStamp as String?,
    );
  }
}

extension $ApplicationRoleCopyWith on ApplicationRole {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfApplicationRole.copyWith(...)` or `instanceOfApplicationRole.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApplicationRoleCWProxy get copyWith => _$ApplicationRoleCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplicationRole _$ApplicationRoleFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ApplicationRole', json, ($checkedConvert) {
      final val = ApplicationRole(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String?),
        normalizedName: $checkedConvert('normalizedName', (v) => v as String?),
        concurrencyStamp: $checkedConvert(
          'concurrencyStamp',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$ApplicationRoleToJson(ApplicationRole instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'normalizedName': ?instance.normalizedName,
      'concurrencyStamp': ?instance.concurrencyStamp,
    };
