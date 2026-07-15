part of 'performance_bloc.dart';

@freezed
class PerformanceEvent with _$PerformanceEvent {
  const factory PerformanceEvent.start(List<Song> setlist) = _Start;
  const factory PerformanceEvent.nextSong() = _NextSong;
  const factory PerformanceEvent.previousSong() = _PreviousSong;
  const factory PerformanceEvent.toggleScroll() = _ToggleScroll;
  const factory PerformanceEvent.updateScrollSpeed(double speed) = _UpdateScrollSpeed;
  const factory PerformanceEvent.exitMode() = _ExitMode;
}
