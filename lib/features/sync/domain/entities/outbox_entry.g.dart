// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OutboxEntry _$OutboxEntryFromJson(Map<String, dynamic> json) => _OutboxEntry(
  operationId: json['operationId'] as String,
  entityType: json['entityType'] as String,
  entityId: json['entityId'] as String,
  fieldName: json['fieldName'] as String?,
  oldValue: json['oldValue'] as String?,
  newValue: json['newValue'] as String?,
  operationType: json['operationType'] as String,
  hlcTimestamp: json['hlcTimestamp'] as String,
  userId: json['userId'] as String,
  status: json['status'] as String? ?? 'pending',
  retryCount: (json['retryCount'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$OutboxEntryToJson(_OutboxEntry instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'entityType': instance.entityType,
      'entityId': instance.entityId,
      'fieldName': instance.fieldName,
      'oldValue': instance.oldValue,
      'newValue': instance.newValue,
      'operationType': instance.operationType,
      'hlcTimestamp': instance.hlcTimestamp,
      'userId': instance.userId,
      'status': instance.status,
      'retryCount': instance.retryCount,
      'createdAt': instance.createdAt.toIso8601String(),
    };
