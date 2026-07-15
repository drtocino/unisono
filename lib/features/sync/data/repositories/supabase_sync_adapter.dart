import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:unisono/features/sync/domain/entities/conflict.dart';
import 'package:unisono/features/sync/domain/entities/outbox_entry.dart';
import 'package:unisono/features/sync/domain/entities/sync_checkpoint.dart';
import 'package:unisono/features/sync/domain/repositories/sync_repository.dart';

@LazySingleton(as: SyncPort)
class SupabaseSyncAdapter implements SyncPort {
  final SupabaseClient client;

  SupabaseSyncAdapter(this.client);

  @override
  Future<Either<String, Unit>> pushChanges(List<OutboxEntry> entries) async {
    try {
      if (entries.isEmpty) return const Right(unit);
      
      // Usually, you would push outbox entries in a batch
      // For this implementation, we use an RPC or just batch inserts
      // To simplify, we push directly to a "sync_events" table
      
      final payload = entries.map((e) => {
        'operation_id': e.operationId,
        'entity_type': e.entityType,
        'entity_id': e.entityId,
        'field_name': e.fieldName,
        'old_value': e.oldValue,
        'new_value': e.newValue,
        'operation_type': e.operationType,
        'hlc_timestamp': e.hlcTimestamp,
        'user_id': e.userId,
      }).toList();
      
      await client.from('sync_events').insert(payload);
      
      return const Right(unit);
    } catch (e) {
      return Left('Failed to push changes: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, List<Map<String, dynamic>>>> pullChanges(String entityType, SyncCheckpoint? lastCheckpoint) async {
    try {
      final query = client.from('sync_events').select().eq('entity_type', entityType);
      
      if (lastCheckpoint != null) {
        query.gt('hlc_timestamp', lastCheckpoint.lastHlcTimestamp);
      }
      
      query.order('hlc_timestamp', ascending: true);
      
      final response = await query;
      return Right(List<Map<String, dynamic>>.from(response));
    } catch (e) {
      return Left('Failed to pull changes: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, Unit>> resolveConflict(Conflict conflict, String resolution, {String? manualValue}) async {
    try {
      await client.from('conflicts').insert({
        'id': conflict.id,
        'entity_type': conflict.entityType,
        'entity_id': conflict.entityId,
        'field_name': conflict.fieldName,
        'resolution': resolution,
        'resolved_value': resolution == 'manual' ? manualValue : (resolution == 'local' ? conflict.localValue : conflict.remoteValue),
        'resolved_at': DateTime.now().toIso8601String(),
      });
      return const Right(unit);
    } catch (e) {
      return Left('Failed to resolve conflict: ${e.toString()}');
    }
  }
}
