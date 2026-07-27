part of 'chord_chart_bloc.dart';

@freezed
class ChordChartState with _$ChordChartState {
  const factory ChordChartState.initial() = _Initial;
  const factory ChordChartState.editing({
    required String songId,
    required String rawText,
    required ChordChart parsedChart,
    required int transpositionSteps,
  }) = _Editing;
}
