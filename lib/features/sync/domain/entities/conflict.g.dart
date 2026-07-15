// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conflict.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Conflict _$ConflictFromJson(Map<String, dynamic> json) => _Conflict(
  id: json['id'] as String,
  entityType: json['entityType'] as String,
  entityId: json['entityId'] as String,
  fieldName: json['fieldName'] as String,
  localValue: json['localValue'] as String,
  remoteValue: json['remoteValue'] as String,
  localHlc: json['localHlc'] as String,
  remoteHlc: json['remoteHlc'] as String,
  localUserId: json['localUserId'] as String,
  remoteUserId: json['remoteUserId'] as String,
  resolution: json['resolution'] as String?,
  resolvedValue: json['resolvedValue'] as String?,
  resolvedAt: json['resolvedAt'] == null
      ? null
      : DateTime.parse(json['resolvedAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ConflictToJson(_Conflict instance) => <String, dynamic>{
  'id': instance.id,
  'entityType': instance.entityType,
  'entityId': instance.entityId,
  'fieldName': instance.fieldName,
  'localValue': instance.localValue,
  'remoteValue': instance.remoteValue,
  'localHlc': instance.localHlc,
  'remoteHlc': instance.remoteHlc,
  'localUserId': instance.localUserId,
  'remoteUserId': instance.remoteUserId,
  'resolution': instance.resolution,
  'resolvedValue': instance.resolvedValue,
  'resolvedAt': instance.resolvedAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
};
