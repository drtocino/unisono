import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/sync/domain/entities/sync_checkpoint.dart';
import 'package:unisono/features/sync/domain/repositories/sync_repository.dart';

@injectable
class SyncPull {
  final SyncPort repository;

  SyncPull(this.repository);

  Future<Either<String, List<Map<String, dynamic>>>> call(String entityType, SyncCheckpoint? lastCheckpoint) {
    if (entityType.isEmpty) return Future.value(const Left('Invalid entity type'));
    return repository.pullChanges(entityType, lastCheckpoint);
  }
}
