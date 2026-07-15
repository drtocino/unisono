import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart' as drift;
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:unisono/core/sync/models/hlc.dart';

@injectable
class OutboxLogger {
  final UnisonoDatabase db;

  OutboxLogger(this.db);

  /// Logs an operation to the outbox to be synchronized later.
  Future<void> logOperation({
    required String entityType,
    required String entityId,
    required String operationType, // 'INSERT', 'UPDATE', 'DELETE'
    String? fieldName,
    String? oldValue,
    String? newValue,
    required String userId,
    required String nodeId,
  }) async {
    final hlc = Hlc(DateTime.now(), 0, nodeId);
    
    await db.into(db.outboxEntries).insert(
      OutboxEntriesCompanion.insert(
        operationId: uuid(),
        entityType: entityType,
        entityId: entityId,
        operationType: operationType,
        hlcTimestamp: hlc.toString(),
        userId: userId,
        status: const drift.Value('pending'),
        createdAt: DateTime.now(),
        fieldName: drift.Value(fieldName),
        oldValue: drift.Value(oldValue),
        newValue: drift.Value(newValue),
      )
    );
  }
}
