//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_bindings/src/model/audit_log_outcome.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'audit_log_entry.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AuditLogEntry {
  /// Returns a new [AuditLogEntry] instance.
  AuditLogEntry({
    this.id,

    required this.action,

    this.category,

    this.outcome,

    this.actorKind,

    this.actorId,

    this.onBehalfOfId,

    this.targetKind,

    this.targetId,

    this.reason,

    this.failureCode,

    required this.messageType,

    this.correlationId,

    this.occurredAtUtc,

    this.duration,

    this.properties,
  });

  @JsonKey(name: r'id', required: false, includeIfNull: false)
  final String? id;

  @JsonKey(name: r'action', required: true, includeIfNull: false)
  final String action;

  @JsonKey(name: r'category', required: false, includeIfNull: false)
  final String? category;

  @JsonKey(name: r'outcome', required: false, includeIfNull: false)
  final AuditLogOutcome? outcome;

  @JsonKey(name: r'actorKind', required: false, includeIfNull: false)
  final String? actorKind;

  @JsonKey(name: r'actorId', required: false, includeIfNull: false)
  final String? actorId;

  @JsonKey(name: r'onBehalfOfId', required: false, includeIfNull: false)
  final String? onBehalfOfId;

  @JsonKey(name: r'targetKind', required: false, includeIfNull: false)
  final String? targetKind;

  @JsonKey(name: r'targetId', required: false, includeIfNull: false)
  final String? targetId;

  @JsonKey(name: r'reason', required: false, includeIfNull: false)
  final String? reason;

  @JsonKey(name: r'failureCode', required: false, includeIfNull: false)
  final String? failureCode;

  @JsonKey(name: r'messageType', required: true, includeIfNull: false)
  final String messageType;

  @JsonKey(name: r'correlationId', required: false, includeIfNull: false)
  final String? correlationId;

  @JsonKey(name: r'occurredAtUtc', required: false, includeIfNull: false)
  final DateTime? occurredAtUtc;

  @JsonKey(name: r'duration', required: false, includeIfNull: false)
  final String? duration;

  @JsonKey(name: r'properties', required: false, includeIfNull: false)
  final Map<String, String>? properties;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditLogEntry &&
          other.id == id &&
          other.action == action &&
          other.category == category &&
          other.outcome == outcome &&
          other.actorKind == actorKind &&
          other.actorId == actorId &&
          other.onBehalfOfId == onBehalfOfId &&
          other.targetKind == targetKind &&
          other.targetId == targetId &&
          other.reason == reason &&
          other.failureCode == failureCode &&
          other.messageType == messageType &&
          other.correlationId == correlationId &&
          other.occurredAtUtc == occurredAtUtc &&
          other.duration == duration &&
          other.properties == properties;

  @override
  int get hashCode =>
      id.hashCode +
      action.hashCode +
      (category == null ? 0 : category.hashCode) +
      outcome.hashCode +
      (actorKind == null ? 0 : actorKind.hashCode) +
      (actorId == null ? 0 : actorId.hashCode) +
      (onBehalfOfId == null ? 0 : onBehalfOfId.hashCode) +
      (targetKind == null ? 0 : targetKind.hashCode) +
      (targetId == null ? 0 : targetId.hashCode) +
      (reason == null ? 0 : reason.hashCode) +
      (failureCode == null ? 0 : failureCode.hashCode) +
      messageType.hashCode +
      (correlationId == null ? 0 : correlationId.hashCode) +
      occurredAtUtc.hashCode +
      duration.hashCode +
      properties.hashCode;

  factory AuditLogEntry.fromJson(Map<String, dynamic> json) =>
      _$AuditLogEntryFromJson(json);

  Map<String, dynamic> toJson() => _$AuditLogEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
