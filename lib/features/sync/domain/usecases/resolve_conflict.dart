import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/sync/domain/entities/conflict.dart';
import 'package:unisono/features/sync/domain/repositories/sync_repository.dart';

@injectable
class ResolveConflict {
  final SyncPort repository;

  ResolveConflict(this.repository);

  Future<Either<String, Unit>> call(Conflict conflict, String resolution, {String? manualValue}) {
    if (resolution != 'local' && resolution != 'remote' && resolution != 'manual') {
      return Future.value(const Left('Invalid resolution strategy'));
    }
    if (resolution == 'manual' && manualValue == null) {
      return Future.value(const Left('Manual resolution requires a manualValue'));
    }
    return repository.resolveConflict(conflict, resolution, manualValue: manualValue);
  }
}
