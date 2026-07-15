import 'package:fpdart/fpdart.dart';
import 'package:unisono/features/sync/domain/entities/conflict.dart';
import 'package:unisono/features/sync/domain/entities/outbox_entry.dart';
import 'package:unisono/features/sync/domain/entities/sync_checkpoint.dart';

abstract class SyncPort {
  /// Pushes pending outbox entries to the remote server.
  Future<Either<String, Unit>> pushChanges(List<OutboxEntry> entries);

  /// Pulls changes from the remote server for a specific entity type since the last checkpoint.
  Future<Either<String, List<Map<String, dynamic>>>> pullChanges(String entityType, SyncCheckpoint? lastCheckpoint);

  /// Resolves a conflict by choosing the local, remote, or a manual resolution.
  Future<Either<String, Unit>> resolveConflict(Conflict conflict, String resolution, {String? manualValue});
}
