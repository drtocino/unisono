part of 'sync_status_bloc.dart';

@freezed
sealed class SyncStatusEvent with _$SyncStatusEvent {
  const factory SyncStatusEvent.started() = _Started;
  const factory SyncStatusEvent.syncStarted() = _SyncStarted;
  const factory SyncStatusEvent.syncCompleted() = _SyncCompleted;
  const factory SyncStatusEvent.syncFailed(String error) = _SyncFailed;
}
