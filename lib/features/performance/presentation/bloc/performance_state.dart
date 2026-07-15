part of 'performance_bloc.dart';

@freezed
class PerformanceState with _$PerformanceState {
  const factory PerformanceState.initial() = _Initial;
  const factory PerformanceState.loading() = _Loading;
  const factory PerformanceState.active({
    required List<Song> setlist,
    required int currentIndex,
    required bool isScrolling,
    required double scrollSpeed,
  }) = _Active;
  const factory PerformanceState.error(String message) = _Error;
}
