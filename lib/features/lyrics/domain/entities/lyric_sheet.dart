import 'package:freezed_annotation/freezed_annotation.dart';

part 'lyric_sheet.freezed.dart';

@freezed
sealed class LyricSheet with _$LyricSheet {
  const factory LyricSheet({
    @Default([]) List<LyricSection> sections,
  }) = _LyricSheet;
}

@freezed
sealed class LyricSection with _$LyricSection {
  const factory LyricSection({
    String? title,
    @Default(1) int repetitions,
    @Default([]) List<String> lines,
  }) = _LyricSection;
}
