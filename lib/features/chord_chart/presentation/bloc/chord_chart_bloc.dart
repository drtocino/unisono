import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';
import 'package:unisono/features/chord_chart/domain/usecases/parse_chord_mark.dart';
import 'package:unisono/features/chord_chart/domain/usecases/transpose_chart.dart';
import 'package:unisono/features/chord_chart/domain/usecases/save_chart.dart';

part 'chord_chart_event.dart';
part 'chord_chart_state.dart';
part 'chord_chart_bloc.freezed.dart';

@injectable
class ChordChartBloc extends Bloc<ChordChartEvent, ChordChartState> {
  final ParseChordMark parseChordMark;
  final TransposeChart transposeChart;
  final SaveChart saveChart;

  ChordChartBloc(this.parseChordMark, this.transposeChart, this.saveChart) : super(const ChordChartState.initial()) {
    on<_LoadChart>(_onLoadChart);
    on<_TextChanged>(_onTextChanged);
    on<_Transpose>(_onTranspose);
  }

  void _onLoadChart(_LoadChart event, Emitter<ChordChartState> emit) {
    final chart = parseChordMark(event.rawText);
    emit(ChordChartState.editing(
      songId: event.songId,
      rawText: event.rawText,
      parsedChart: chart,
      transpositionSteps: 0,
    ));
  }

  void _onTextChanged(_TextChanged event, Emitter<ChordChartState> emit) {
    final currentState = state;
    if (currentState is _Editing) {
      final chart = parseChordMark(event.text);
      final transposedChart = transposeChart(chart, currentState.transpositionSteps);
      
      saveChart(currentState.songId, event.text);
      
      emit(currentState.copyWith(
        rawText: event.text,
        parsedChart: transposedChart, // Store the transposed version for rendering
      ));
    }
  }

  void _onTranspose(_Transpose event, Emitter<ChordChartState> emit) {
    final currentState = state;
    if (currentState is _Editing) {
      final newSteps = currentState.transpositionSteps + event.steps;
      final baseChart = parseChordMark(currentState.rawText);
      final transposedChart = transposeChart(baseChart, newSteps);
      
      // Wait, transposition is presentation-only (until we add base key). 
      // But for FR-002 if we need to save transposition, it's not saved in format text yet.
      // Currently, it just transposes. Save chart only saves rawText. So no need to save chart here
      // unless we modify the rawText. Actually, transposeChart doesn't modify raw text, just parsedChart.
      // We will leave transposition as view state for now.

      emit(currentState.copyWith(
        transpositionSteps: newSteps,
        parsedChart: transposedChart,
      ));
    }
  }
}
