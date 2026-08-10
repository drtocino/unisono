part of 'sync_status_bloc.dart';

enum SyncStateStatus { idle, syncing, success, error }

@freezed
sealed class SyncStatusState with _$SyncStatusState {
  const factory SyncStatusState({
    @Default(SyncStateStatus.idle) SyncStateStatus status,
    DateTime? lastSyncTime,
    String? lastErrorMessage,
    Conflict? pendingConflict,
  }) = _SyncStatusState;
}
