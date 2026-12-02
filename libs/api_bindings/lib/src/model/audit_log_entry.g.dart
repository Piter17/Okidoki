// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_entry.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AuditLogEntryCWProxy {
  AuditLogEntry id(String? id);

  AuditLogEntry action(String action);

  AuditLogEntry category(String? category);

  AuditLogEntry outcome(AuditLogOutcome? outcome);

  AuditLogEntry actorKind(String? actorKind);

  AuditLogEntry actorId(String? actorId);

  AuditLogEntry onBehalfOfId(String? onBehalfOfId);

  AuditLogEntry targetKind(String? targetKind);

  AuditLogEntry targetId(String? targetId);

  AuditLogEntry reason(String? reason);

  AuditLogEntry failureCode(String? failureCode);

  AuditLogEntry messageType(String messageType);

  AuditLogEntry correlationId(String? correlationId);

  AuditLogEntry occurredAtUtc(DateTime? occurredAtUtc);

  AuditLogEntry duration(String? duration);

  AuditLogEntry properties(Map<String, String>? properties);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AuditLogEntry(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AuditLogEntry(...).copyWith(id: 12, name: "My name")
  /// ```
  AuditLogEntry call({
    String? id,
    String action,
    String? category,
    AuditLogOutcome? outcome,
    String? actorKind,
    String? actorId,
    String? onBehalfOfId,
    String? targetKind,
    String? targetId,
    String? reason,
    String? failureCode,
    String messageType,
    String? correlationId,
    DateTime? occurredAtUtc,
    String? duration,
    Map<String, String>? properties,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAuditLogEntry.copyWith(...)` or call `instanceOfAuditLogEntry.copyWith.fieldName(value)` for a single field.
class _$AuditLogEntryCWProxyImpl implements _$AuditLogEntryCWProxy {
  const _$AuditLogEntryCWProxyImpl(this._value);

  final AuditLogEntry _value;

  @override
  AuditLogEntry id(String? id) => call(id: id);

  @override
  AuditLogEntry action(String action) => call(action: action);

  @override
  AuditLogEntry category(String? category) => call(category: category);

  @override
  AuditLogEntry outcome(AuditLogOutcome? outcome) => call(outcome: outcome);

  @override
  AuditLogEntry actorKind(String? actorKind) => call(actorKind: actorKind);

  @override
  AuditLogEntry actorId(String? actorId) => call(actorId: actorId);

  @override
  AuditLogEntry onBehalfOfId(String? onBehalfOfId) =>
      call(onBehalfOfId: onBehalfOfId);

  @override
  AuditLogEntry targetKind(String? targetKind) => call(targetKind: targetKind);

  @override
  AuditLogEntry targetId(String? targetId) => call(targetId: targetId);

  @override
  AuditLogEntry reason(String? reason) => call(reason: reason);

  @override
  AuditLogEntry failureCode(String? failureCode) =>
      call(failureCode: failureCode);

  @override
  AuditLogEntry messageType(String messageType) =>
      call(messageType: messageType);

  @override
  AuditLogEntry correlationId(String? correlationId) =>
      call(correlationId: correlationId);

  @override
  AuditLogEntry occurredAtUtc(DateTime? occurredAtUtc) =>
      call(occurredAtUtc: occurredAtUtc);

  @override
  AuditLogEntry duration(String? duration) => call(duration: duration);

  @override
  AuditLogEntry properties(Map<String, String>? properties) =>
      call(properties: properties);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AuditLogEntry(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AuditLogEntry(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AuditLogEntry call({
    Object? id = const $CopyWithPlaceholder(),
    Object? action = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? outcome = const $CopyWithPlaceholder(),
    Object? actorKind = const $CopyWithPlaceholder(),
    Object? actorId = const $CopyWithPlaceholder(),
    Object? onBehalfOfId = const $CopyWithPlaceholder(),
    Object? targetKind = const $CopyWithPlaceholder(),
    Object? targetId = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? failureCode = const $CopyWithPlaceholder(),
    Object? messageType = const $CopyWithPlaceholder(),
    Object? correlationId = const $CopyWithPlaceholder(),
    Object? occurredAtUtc = const $CopyWithPlaceholder(),
    Object? duration = const $CopyWithPlaceholder(),
    Object? properties = const $CopyWithPlaceholder(),
  }) {
    return AuditLogEntry(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String?,
      action: action == const $CopyWithPlaceholder() || action == null
          ? _value.action
          // ignore: cast_nullable_to_non_nullable
          : action as String,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as String?,
      outcome: outcome == const $CopyWithPlaceholder()
          ? _value.outcome
          // ignore: cast_nullable_to_non_nullable
          : outcome as AuditLogOutcome?,
      actorKind: actorKind == const $CopyWithPlaceholder()
          ? _value.actorKind
          // ignore: cast_nullable_to_non_nullable
          : actorKind as String?,
      actorId: actorId == const $CopyWithPlaceholder()
          ? _value.actorId
          // ignore: cast_nullable_to_non_nullable
          : actorId as String?,
      onBehalfOfId: onBehalfOfId == const $CopyWithPlaceholder()
          ? _value.onBehalfOfId
          // ignore: cast_nullable_to_non_nullable
          : onBehalfOfId as String?,
      targetKind: targetKind == const $CopyWithPlaceholder()
          ? _value.targetKind
          // ignore: cast_nullable_to_non_nullable
          : targetKind as String?,
      targetId: targetId == const $CopyWithPlaceholder()
          ? _value.targetId
          // ignore: cast_nullable_to_non_nullable
          : targetId as String?,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String?,
      failureCode: failureCode == const $CopyWithPlaceholder()
          ? _value.failureCode
          // ignore: cast_nullable_to_non_nullable
          : failureCode as String?,
      messageType:
          messageType == const $CopyWithPlaceholder() || messageType == null
          ? _value.messageType
          // ignore: cast_nullable_to_non_nullable
          : messageType as String,
      correlationId: correlationId == const $CopyWithPlaceholder()
          ? _value.correlationId
          // ignore: cast_nullable_to_non_nullable
          : correlationId as String?,
      occurredAtUtc: occurredAtUtc == const $CopyWithPlaceholder()
          ? _value.occurredAtUtc
          // ignore: cast_nullable_to_non_nullable
          : occurredAtUtc as DateTime?,
      duration: duration == const $CopyWithPlaceholder()
          ? _value.duration
          // ignore: cast_nullable_to_non_nullable
          : duration as String?,
      properties: properties == const $CopyWithPlaceholder()
          ? _value.properties
          // ignore: cast_nullable_to_non_nullable
          : properties as Map<String, String>?,
    );
  }
}

extension $AuditLogEntryCopyWith on AuditLogEntry {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAuditLogEntry.copyWith(...)` or `instanceOfAuditLogEntry.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AuditLogEntryCWProxy get copyWith => _$AuditLogEntryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuditLogEntry _$AuditLogEntryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AuditLogEntry', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['action', 'messageType']);
      final val = AuditLogEntry(
        id: $checkedConvert('id', (v) => v as String?),
        action: $checkedConvert('action', (v) => v as String),
        category: $checkedConvert('category', (v) => v as String?),
        outcome: $checkedConvert(
          'outcome',
          (v) => $enumDecodeNullable(_$AuditLogOutcomeEnumMap, v),
        ),
        actorKind: $checkedConvert('actorKind', (v) => v as String?),
        actorId: $checkedConvert('actorId', (v) => v as String?),
        onBehalfOfId: $checkedConvert('onBehalfOfId', (v) => v as String?),
        targetKind: $checkedConvert('targetKind', (v) => v as String?),
        targetId: $checkedConvert('targetId', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String?),
        failureCode: $checkedConvert('failureCode', (v) => v as String?),
        messageType: $checkedConvert('messageType', (v) => v as String),
        correlationId: $checkedConvert('correlationId', (v) => v as String?),
        occurredAtUtc: $checkedConvert(
          'occurredAtUtc',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        duration: $checkedConvert('duration', (v) => v as String?),
        properties: $checkedConvert(
          'properties',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AuditLogEntryToJson(AuditLogEntry instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'action': instance.action,
      'category': ?instance.category,
      'outcome': ?_$AuditLogOutcomeEnumMap[instance.outcome],
      'actorKind': ?instance.actorKind,
      'actorId': ?instance.actorId,
      'onBehalfOfId': ?instance.onBehalfOfId,
      'targetKind': ?instance.targetKind,
      'targetId': ?instance.targetId,
      'reason': ?instance.reason,
      'failureCode': ?instance.failureCode,
      'messageType': instance.messageType,
      'correlationId': ?instance.correlationId,
      'occurredAtUtc': ?instance.occurredAtUtc?.toIso8601String(),
      'duration': ?instance.duration,
      'properties': ?instance.properties,
    };

const _$AuditLogOutcomeEnumMap = {
  AuditLogOutcome.succeeded: 'Succeeded',
  AuditLogOutcome.denied: 'Denied',
  AuditLogOutcome.failed: 'Failed',
  AuditLogOutcome.canceled: 'Canceled',
  AuditLogOutcome.invalid: 'Invalid',
};
