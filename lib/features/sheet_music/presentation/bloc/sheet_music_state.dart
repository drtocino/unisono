import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/annotation.dart';

part 'sheet_music_state.freezed.dart';

@freezed
class SheetMusicState with _$SheetMusicState {
  const factory SheetMusicState.initial() = _Initial;
  const factory SheetMusicState.loading() = _Loading;
  const factory SheetMusicState.viewing({
    required String sheetId,
    required String meiData,
    @Default(1.0) double zoomLevel,
    @Default(false) bool isSplitViewEnabled,
    @Default(1.0) double splitViewSecondaryZoom,
    required List<Annotation> annotations,
  }) = _Viewing;
  const factory SheetMusicState.error(String message) = _Error;
}
