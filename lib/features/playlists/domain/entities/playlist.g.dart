// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Playlist _$PlaylistFromJson(Map<String, dynamic> json) => _Playlist(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  name: json['name'] as String,
  serviceDate: json['serviceDate'] == null
      ? null
      : DateTime.parse(json['serviceDate'] as String),
  serviceType: json['serviceType'] as String?,
  notes: json['notes'] as String?,
  isLocked: json['isLocked'] as bool? ?? false,
  lockedBy: json['lockedBy'] as String?,
  lockedAt: json['lockedAt'] == null
      ? null
      : DateTime.parse(json['lockedAt'] as String),
  createdBy: json['createdBy'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$PlaylistToJson(_Playlist instance) => <String, dynamic>{
  'id': instance.id,
  'groupId': instance.groupId,
  'name': instance.name,
  'serviceDate': instance.serviceDate?.toIso8601String(),
  'serviceType': instance.serviceType,
  'notes': instance.notes,
  'isLocked': instance.isLocked,
  'lockedBy': instance.lockedBy,
  'lockedAt': instance.lockedAt?.toIso8601String(),
  'createdBy': instance.createdBy,
  'createdAt': instance.createdAt.toIso8601String(),
};
