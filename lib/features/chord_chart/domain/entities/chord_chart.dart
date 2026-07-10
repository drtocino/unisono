import 'package:freezed_annotation/freezed_annotation.dart';

part 'chord_chart.freezed.dart';

@freezed
sealed class ChordChart with _$ChordChart {
  const factory ChordChart({
    @Default([]) List<Section> sections,
  }) = _ChordChart;
}

@freezed
sealed class Section with _$Section {
  const factory Section({
    String? title,
    @Default([]) List<ChordLine> lines,
  }) = _Section;
}

@freezed
sealed class ChordLine with _$ChordLine {
  const factory ChordLine({
    @Default('') String lyrics,
    @Default([]) List<ChordPosition> chords,
  }) = _ChordLine;
}

@freezed
sealed class ChordPosition with _$ChordPosition {
  const factory ChordPosition({
    required String chord,
    required int position, // Index in the lyrics string
  }) = _ChordPosition;
}
