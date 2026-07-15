import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'sync_status_bloc.freezed.dart';
part 'sync_status_event.dart';
part 'sync_status_state.dart';

@injectable
class SyncStatusBloc extends Bloc<SyncStatusEvent, SyncStatusState> {
  SyncStatusBloc() : super(const SyncStatusState()) {
    on<_Started>((event, emit) {
      emit(state.copyWith(status: SyncStateStatus.idle));
    });
    
    on<_SyncStarted>((event, emit) {
      emit(state.copyWith(status: SyncStateStatus.syncing));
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
