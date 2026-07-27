part of 'chord_chart_bloc.dart';

@freezed
class ChordChartEvent with _$ChordChartEvent {
  const factory ChordChartEvent.loadChart(String songId, String rawText) = _LoadChart;
  const factory ChordChartEvent.textChanged(String text) = _TextChanged;
  const factory ChordChartEvent.transpose(int steps) = _Transpose;
}
