//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:snowflake_id/snowflake_id.dart';
import 'package:api_bindings/src/model/application_role.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'identity_dto.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class IdentityDto {
  /// Returns a new [IdentityDto] instance.
  IdentityDto({
    required this.userId,

    this.email,

    required this.isEmailConfirmed,

    required this.roles,
  });

  @JsonKey(name: r'userId', required: true, includeIfNull: false)
  final SnowflakeId userId;

  @JsonKey(name: r'email', required: false, includeIfNull: false)
  final String? email;

  @JsonKey(name: r'isEmailConfirmed', required: true, includeIfNull: false)
  final bool isEmailConfirmed;

  @JsonKey(name: r'roles', required: true, includeIfNull: false)
  final List<ApplicationRole> roles;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IdentityDto &&
          other.userId == userId &&
          other.email == email &&
          other.isEmailConfirmed == isEmailConfirmed &&
          other.roles == roles;

  @override
  int get hashCode =>
      userId.hashCode +
      (email == null ? 0 : email.hashCode) +
      isEmailConfirmed.hashCode +
      roles.hashCode;

  factory IdentityDto.fromJson(Map<String, dynamic> json) =>
      _$IdentityDtoFromJson(json);

  Map<String, dynamic> toJson() => _$IdentityDtoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
