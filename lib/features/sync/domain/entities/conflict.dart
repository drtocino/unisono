import 'package:freezed_annotation/freezed_annotation.dart';

part 'conflict.freezed.dart';
part 'conflict.g.dart';

@freezed
sealed class Conflict with _$Conflict {
  const factory Conflict({
    required String id,
    required String entityType,
    required String entityId,
    required String fieldName,
    required String localValue,
    required String remoteValue,
    required String localHlc,
    required String remoteHlc,
    required String localUserId,
    required String remoteUserId,
    String? resolution, // 'local', 'remote', 'manual'
    String? resolvedValue,
    DateTime? resolvedAt,
    required DateTime createdAt,
  }) = _Conflict;

  factory Conflict.fromJson(Map<String, dynamic> json) => _$ConflictFromJson(json);
}
