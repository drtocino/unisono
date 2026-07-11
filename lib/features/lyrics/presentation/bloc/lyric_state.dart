part of 'lyric_bloc.dart';

@freezed
sealed class LyricState with _$LyricState {
  const factory LyricState.initial() = _Initial;
  const factory LyricState.editing({
    required String songId,
    required String rawText,
    required LyricSheet parsedSheet,
    required bool isSaving,
  }) = _Editing;
}
