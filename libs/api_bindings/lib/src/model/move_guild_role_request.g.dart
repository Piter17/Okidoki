// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_guild_role_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MoveGuildRoleRequestCWProxy {
  MoveGuildRoleRequest belowRoleId(SnowflakeId? belowRoleId);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MoveGuildRoleRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MoveGuildRoleRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  MoveGuildRoleRequest call({SnowflakeId? belowRoleId});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMoveGuildRoleRequest.copyWith(...)` or call `instanceOfMoveGuildRoleRequest.copyWith.fieldName(value)` for a single field.
class _$MoveGuildRoleRequestCWProxyImpl
    implements _$MoveGuildRoleRequestCWProxy {
  const _$MoveGuildRoleRequestCWProxyImpl(this._value);

  final MoveGuildRoleRequest _value;

  @override
  MoveGuildRoleRequest belowRoleId(SnowflakeId? belowRoleId) =>
      call(belowRoleId: belowRoleId);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MoveGuildRoleRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MoveGuildRoleRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MoveGuildRoleRequest call({
    Object? belowRoleId = const $CopyWithPlaceholder(),
  }) {
    return MoveGuildRoleRequest(
      belowRoleId: belowRoleId == const $CopyWithPlaceholder()
          ? _value.belowRoleId
          // ignore: cast_nullable_to_non_nullable
          : belowRoleId as SnowflakeId?,
    );
  }
}

extension $MoveGuildRoleRequestCopyWith on MoveGuildRoleRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMoveGuildRoleRequest.copyWith(...)` or `instanceOfMoveGuildRoleRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MoveGuildRoleRequestCWProxy get copyWith =>
      _$MoveGuildRoleRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoveGuildRoleRequest _$MoveGuildRoleRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MoveGuildRoleRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['belowRoleId']);
  final val = MoveGuildRoleRequest(
    belowRoleId: $checkedConvert(
      'belowRoleId',
      (v) => v == null ? null : SnowflakeId.fromJson(v),
    ),
  );
  return val;
});

Map<String, dynamic> _$MoveGuildRoleRequestToJson(
  MoveGuildRoleRequest instance,
) => <String, dynamic>{'belowRoleId': instance.belowRoleId?.toJson()};
