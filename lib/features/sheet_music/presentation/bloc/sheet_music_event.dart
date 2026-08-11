import 'package:freezed_annotation/freezed_annotation.dart';

part 'sheet_music_event.freezed.dart';

@freezed
class SheetMusicEvent with _$SheetMusicEvent {
  const factory SheetMusicEvent.loadFileContent(String sheetId, String rawData) = _LoadFileContent;
  const factory SheetMusicEvent.changeZoom(double zoom) = _ChangeZoom;
  const factory SheetMusicEvent.toggleSplitView() = _ToggleSplitView;
  const factory SheetMusicEvent.changeSecondaryZoom(double zoom) = _ChangeSecondaryZoom;
}
