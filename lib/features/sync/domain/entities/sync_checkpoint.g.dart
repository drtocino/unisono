// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_checkpoint.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncCheckpoint _$SyncCheckpointFromJson(Map<String, dynamic> json) =>
    _SyncCheckpoint(
      entityType: json['entityType'] as String,
      lastHlcTimestamp: json['lastHlcTimestamp'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$SyncCheckpointToJson(_SyncCheckpoint instance) =>
    <String, dynamic>{
      'entityType': instance.entityType,
      'lastHlcTimestamp': instance.lastHlcTimestamp,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
