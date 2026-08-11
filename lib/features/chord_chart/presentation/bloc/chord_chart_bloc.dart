import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';
import 'package:unisono/features/chord_chart/domain/usecases/parse_chord_mark.dart';
import 'package:unisono/features/chord_chart/domain/usecases/transpose_chart.dart';
import 'package:unisono/features/chord_chart/domain/usecases/save_chart.dart';
import 'package:unisono/core/storage/unisono_database.dart';

part 'chord_chart_event.dart';
part 'chord_chart_state.dart';
part 'chord_chart_bloc.freezed.dart';

@injectable
class ChordChartBloc extends Bloc<ChordChartEvent, ChordChartState> {
  final ParseChordMark parseChordMark;
  final TransposeChart transposeChart;
  final SaveChart saveChart;
  final UnisonoDatabase database;

  ChordChartBloc(this.parseChordMark, this.transposeChart, this.saveChart, this.database) : super(const ChordChartState.initial()) {
    on<_LoadChart>(_onLoadChart);
    on<_TextChanged>(_onTextChanged);
    on<_Transpose>(_onTranspose);
    on<_ToggleNashville>(_onToggleNashville);
    on<_ChangeViewMode>(_onChangeViewMode);
  }

  Future<void> _onLoadChart(_LoadChart event, Emitter<ChordChartState> emit) async {
    final chart = parseChordMark(event.rawText);
    final prefs = await database.getSongPreferences(event.songId);
    
    emit(ChordChartState.editing(
      songId: event.songId,
      rawText: event.rawText,
      parsedChart: chart,
      transpositionSteps: 0,
      songKey: event.songKey,
      useNashvilleNumbers: prefs.useNashvilleNumbers,
      viewMode: prefs.viewMode,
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

  Future<void> _onToggleNashville(_ToggleNashville event, Emitter<ChordChartState> emit) async {
    final currentState = state;
    if (currentState is _Editing) {
      final newValue = !currentState.useNashvilleNumbers;
      emit(currentState.copyWith(useNashvilleNumbers: newValue));
      final prefs = await database.getSongPreferences(currentState.songId);
      await database.updateSongPreference(prefs.copyWith(useNashvilleNumbers: newValue));
    }
  }

  Future<void> _onChangeViewMode(_ChangeViewMode event, Emitter<ChordChartState> emit) async {
    final currentState = state;
    if (currentState is _Editing) {
      emit(currentState.copyWith(viewMode: event.mode));
      final prefs = await database.getSongPreferences(currentState.songId);
      await database.updateSongPreference(prefs.copyWith(viewMode: event.mode));
    }
  }
}
