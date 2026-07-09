abstract class SyncPort {
  Future<void> pushOutbox();
  Future<void> pullChanges();
  Future<void> resolveConflict(String conflictId, String resolution, String? resolvedValue);
  Stream<SyncStatus> get syncStatus;
}

enum SyncStatus {
  synced,
  pending,
  syncing,
  conflict,
  offline,
  error,
}
