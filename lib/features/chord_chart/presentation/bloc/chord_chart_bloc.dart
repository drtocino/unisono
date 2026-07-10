import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';
import 'package:unisono/features/chord_chart/domain/usecases/parse_chord_mark.dart';
import 'package:unisono/features/chord_chart/domain/usecases/transpose_chart.dart';

part 'chord_chart_event.dart';
part 'chord_chart_state.dart';
part 'chord_chart_bloc.freezed.dart';

@injectable
class ChordChartBloc extends Bloc<ChordChartEvent, ChordChartState> {
  final ParseChordMark parseChordMark;
  final TransposeChart transposeChart;

  ChordChartBloc({
    required this.parseChordMark,
    required this.transposeChart,
  }) : super(const ChordChartState.initial()) {
    on<_TextChanged>(_onTextChanged);
    on<_Transpose>(_onTranspose);
    on<_LoadChart>(_onLoadChart);
  }

  void _onLoadChart(_LoadChart event, Emitter<ChordChartState> emit) {
    final chart = parseChordMark(event.rawText);
    emit(ChordChartState.editing(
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
      emit(currentState.copyWith(
        transpositionSteps: newSteps,
        parsedChart: transposedChart,
      ));
    }
  }
}
