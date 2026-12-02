//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'application_role.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApplicationRole {
  /// Returns a new [ApplicationRole] instance.
  ApplicationRole({
    this.id,

    this.name,

    this.normalizedName,

    this.concurrencyStamp,
  });

  @JsonKey(name: r'id', required: false, includeIfNull: false)
  final String? id;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @JsonKey(name: r'normalizedName', required: false, includeIfNull: false)
  final String? normalizedName;

  @JsonKey(name: r'concurrencyStamp', required: false, includeIfNull: false)
  final String? concurrencyStamp;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplicationRole &&
          other.id == id &&
          other.name == name &&
          other.normalizedName == normalizedName &&
          other.concurrencyStamp == concurrencyStamp;

  @override
  int get hashCode =>
      id.hashCode +
      (name == null ? 0 : name.hashCode) +
      (normalizedName == null ? 0 : normalizedName.hashCode) +
      (concurrencyStamp == null ? 0 : concurrencyStamp.hashCode);

  factory ApplicationRole.fromJson(Map<String, dynamic> json) =>
      _$ApplicationRoleFromJson(json);

  Map<String, dynamic> toJson() => _$ApplicationRoleToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
