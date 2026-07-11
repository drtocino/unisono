part of 'lyric_bloc.dart';

@freezed
sealed class LyricEvent with _$LyricEvent {
  const factory LyricEvent.loadSheet({required String songId, required String rawText}) = _LoadSheet;
  const factory LyricEvent.textChanged(String text) = _TextChanged;
  const factory LyricEvent.forceSave() = _ForceSave;
}
