import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/mockito.dart';
import 'package:unisono/features/sync/domain/entities/outbox_entry.dart';
import 'package:unisono/features/sync/domain/repositories/sync_repository.dart';
import 'package:unisono/features/sync/domain/usecases/sync_push.dart';
import 'package:unisono/features/sync/domain/usecases/sync_pull.dart';

class MockSyncPort extends Mock implements SyncPort {
  @override
  Future<Either<String, Unit>> pushChanges(List<OutboxEntry>? entries) {
    return super.noSuchMethod(
      Invocation.method(#pushChanges, [entries]),
      returnValue: Future.value(Right<String, Unit>(unit)),
      returnValueForMissingStub: Future.value(Right<String, Unit>(unit)),
    );
  }

  @override
  Future<Either<String, List<Map<String, dynamic>>>> pullChanges(String? entityType, dynamic lastCheckpoint) {
    return super.noSuchMethod(
      Invocation.method(#pullChanges, [entityType, lastCheckpoint]),
      returnValue: Future.value(Right<String, List<Map<String, dynamic>>>(<Map<String, dynamic>>[])),
      returnValueForMissingStub: Future.value(Right<String, List<Map<String, dynamic>>>(<Map<String, dynamic>>[])),
    );
  }
}

void main() {
  group('Sync Pipeline Integration', () {
    late MockSyncPort mockSyncPort;
    late SyncPush syncPush;
    late SyncPull syncPull;

    setUp(() {
      mockSyncPort = MockSyncPort();
      syncPush = SyncPush(mockSyncPort);
      syncPull = SyncPull(mockSyncPort);
    });

    test('Full push pipeline pushes successfully', () async {
      final entries = [
        OutboxEntry(
          operationId: '1',
          entityType: 'Songs',
          entityId: 'song-1',
          operationType: 'UPDATE',
          hlcTimestamp: '2026-07-11T00:00:00.000Z:0001:node_1',
          userId: 'user-1',
          createdAt: DateTime.now(),
        )
      ];

      when(mockSyncPort.pushChanges(any)).thenAnswer((_) async => Right<String, Unit>(unit));

      final result = await syncPush(entries);

      expect(result.isRight(), isTrue);
      verify(mockSyncPort.pushChanges(entries)).called(1);
    });

    test('Full pull pipeline pulls successfully', () async {
      when(mockSyncPort.pullChanges(any, any)).thenAnswer((_) async => Right<String, List<Map<String, dynamic>>>([
        {'id': 'song-2', 'title': 'Remote Song'}
      ]));

      final result = await syncPull('Songs', null);

      expect(result.isRight(), isTrue);
      result.fold(
        (l) => fail('Should be right'),
        (r) => expect(r.length, 1),
      );
      verify(mockSyncPort.pullChanges('Songs', null)).called(1);
    });
  });
}
