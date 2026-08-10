import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/sync/domain/entities/conflict.dart';
import 'package:unisono/core/sync/engine/sync_engine.dart';

part 'sync_status_bloc.freezed.dart';
part 'sync_status_event.dart';
part 'sync_status_state.dart';

@injectable
class SyncStatusBloc extends Bloc<SyncStatusEvent, SyncStatusState> {
  final SyncEngine _syncEngine;

  SyncStatusBloc(this._syncEngine) : super(const SyncStatusState()) {
    on<_Started>((event, emit) {
      emit(state.copyWith(status: SyncStateStatus.idle));
    });
    
    on<_SyncStarted>((event, emit) async {
      emit(state.copyWith(status: SyncStateStatus.syncing, pendingConflict: null));
      
      try {
        await _syncEngine.runSyncCycle();
        // Since we don't have real conflict yielding from runSyncCycle yet, 
        // we'll assume success if it doesn't throw.
        emit(state.copyWith(
          status: SyncStateStatus.success, 
          lastSyncTime: DateTime.now(),
          lastErrorMessage: null
        ));
      } catch (e) {
        emit(state.copyWith(
          status: SyncStateStatus.error, 
          lastErrorMessage: e.toString()
        ));
      }
    });
    
    on<_SyncCompleted>((event, emit) {
      emit(state.copyWith(
        status: SyncStateStatus.success, 
        lastSyncTime: DateTime.now(),
        lastErrorMessage: null
      ));
    });
    
    on<_SyncFailed>((event, emit) {
      emit(state.copyWith(status: SyncStateStatus.error, lastErrorMessage: event.error));
    });
  }
}
