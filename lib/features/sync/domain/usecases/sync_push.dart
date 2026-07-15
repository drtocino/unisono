import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/sync/domain/entities/outbox_entry.dart';
import 'package:unisono/features/sync/domain/repositories/sync_repository.dart';

@injectable
class SyncPush {
  final SyncPort repository;

  SyncPush(this.repository);

  Future<Either<String, Unit>> call(List<OutboxEntry> entries) {
    if (entries.isEmpty) return Future.value(const Right(unit));
    return repository.pushChanges(entries);
  }
}
