import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/performance/domain/usecases/start_performance.dart';
import 'package:unisono/features/performance/domain/usecases/configure_auto_scroll.dart';

part 'performance_event.dart';
part 'performance_state.dart';
part 'performance_bloc.freezed.dart';

@injectable
class PerformanceBloc extends Bloc<PerformanceEvent, PerformanceState> {
  final StartPerformance _startPerformance;
  final ConfigureAutoScroll _configureAutoScroll;

  PerformanceBloc(this._startPerformance, this._configureAutoScroll) : super(const PerformanceState.initial()) {
    on<PerformanceEvent>((event, emit) async {
      await event.map(
        start: (e) async {
          emit(const PerformanceState.loading());
          final result = await _startPerformance(e.setlist);
          result.fold(
            (err) => emit(PerformanceState.error(err)),
            (_) => emit(PerformanceState.active(
              setlist: e.setlist,
              currentIndex: 0,
              isScrolling: false,
              scrollSpeed: 50.0,
            )),
          );
        },
        nextSong: (e) {
          state.mapOrNull(
            active: (activeState) {
              if (activeState.currentIndex < activeState.setlist.length - 1) {
                emit(activeState.copyWith(currentIndex: activeState.currentIndex + 1));
              }
            },
          );
        },
        previousSong: (e) {
          state.mapOrNull(
            active: (activeState) {
              if (activeState.currentIndex > 0) {
                emit(activeState.copyWith(currentIndex: activeState.currentIndex - 1));
              }
            },
          );
        },
        toggleScroll: (e) {
          state.mapOrNull(
            active: (activeState) {
              emit(activeState.copyWith(isScrolling: !activeState.isScrolling));
            },
          );
        },
        updateScrollSpeed: (e) async {
          final result = await _configureAutoScroll(e.speed);
          result.fold(
            (err) {}, // Ignore errors silently for now or emit an error event
            (_) {
              state.mapOrNull(
                active: (activeState) {
                  emit(activeState.copyWith(scrollSpeed: e.speed));
                },
              );
            },
          );
        },
        exitMode: (e) {
          emit(const PerformanceState.initial());
        },
      );
    });
  }
}
