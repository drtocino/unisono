import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:unisono/features/lyrics/domain/entities/lyric_sheet.dart';
import 'package:unisono/features/lyrics/domain/usecases/auto_save_lyrics.dart';
import 'package:unisono/features/lyrics/domain/usecases/parse_lyrics.dart';

part 'lyric_event.dart';
part 'lyric_state.dart';
part 'lyric_bloc.freezed.dart';

@injectable
class LyricBloc extends Bloc<LyricEvent, LyricState> {
  final AutoSaveLyrics autoSaveLyrics;
  final ParseLyrics parseLyrics;
  Timer? _debounce;

  LyricBloc({
    required this.autoSaveLyrics,
    required this.parseLyrics,
  }) : super(const LyricState.initial()) {
    on<_LoadSheet>(_onLoadSheet);
    on<_TextChanged>(_onTextChanged);
    on<_ForceSave>(_onForceSave);
  }

  void _onLoadSheet(_LoadSheet event, Emitter<LyricState> emit) {
    final sheet = parseLyrics(event.rawText);
    emit(LyricState.editing(
      songId: event.songId,
      rawText: event.rawText,
      parsedSheet: sheet,
      isSaving: false,
    ));
  }

  Future<void> _onTextChanged(_TextChanged event, Emitter<LyricState> emit) async {
    final currentState = state;
    if (currentState is _Editing) {
      final sheet = parseLyrics(event.text);
      emit(currentState.copyWith(
        rawText: event.text,
        parsedSheet: sheet,
        isSaving: true, // Optimistically show saving indicator
      ));

      _debounce?.cancel();
      
      // Creating a completer to wait for the debounce and save
      final completer = Completer<void>();
      
      _debounce = Timer(const Duration(milliseconds: 500), () async {
        if (isClosed) {
          completer.complete();
          return;
        }
        add(const LyricEvent.forceSave());
        completer.complete();
      });
      
      await completer.future;
    }
  }

  Future<void> _onForceSave(_ForceSave event, Emitter<LyricState> emit) async {
    final currentState = state;
    if (currentState is _Editing) {
      await autoSaveLyrics(currentState.songId, currentState.rawText);
      emit(currentState.copyWith(isSaving: false));
    }
  }
  
  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
