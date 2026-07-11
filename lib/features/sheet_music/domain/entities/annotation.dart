import 'dart:ui';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'annotation.freezed.dart';

@freezed
sealed class Annotation with _$Annotation {
  const factory Annotation.text({
    required String id,
    required String text,
    required Offset position,
    required int page,
  }) = TextAnnotation;

  const factory Annotation.stroke({
    required String id,
    required List<Offset> points,
    required Color color,
    required double strokeWidth,
    required int page,
  }) = StrokeAnnotation;
}

@freezed
sealed class SheetMusic with _$SheetMusic {
  const factory SheetMusic({
    required String id,
    required String title,
    required String data, // The raw MusicXML/MEI data or path
    required int totalPages,
    @Default([]) List<Annotation> annotations,
  }) = _SheetMusic;
}

// Data class to wrap the rendered output from Verovio
class RenderedPage {
  final String svgContent;
  final int totalPages;

  RenderedPage({required this.svgContent, required this.totalPages});
}
