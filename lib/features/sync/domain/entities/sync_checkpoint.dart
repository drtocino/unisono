import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_checkpoint.freezed.dart';
part 'sync_checkpoint.g.dart';

@freezed
sealed class SyncCheckpoint with _$SyncCheckpoint {
  const factory SyncCheckpoint({
    required String entityType,
    required String lastHlcTimestamp,
    required DateTime updatedAt,
  }) = _SyncCheckpoint;

  factory SyncCheckpoint.fromJson(Map<String, dynamic> json) => _$SyncCheckpointFromJson(json);
}
