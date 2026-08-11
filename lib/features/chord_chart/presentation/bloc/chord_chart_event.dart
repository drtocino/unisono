part of 'chord_chart_bloc.dart';

@freezed
class ChordChartEvent with _$ChordChartEvent {
  const factory ChordChartEvent.loadChart(String songId, String rawText, {@Default('C') String songKey}) = _LoadChart;
  const factory ChordChartEvent.textChanged(String text) = _TextChanged;
  const factory ChordChartEvent.transpose(int steps) = _Transpose;
  const factory ChordChartEvent.toggleNashville() = _ToggleNashville;
  const factory ChordChartEvent.changeViewMode(String mode) = _ChangeViewMode;
}
