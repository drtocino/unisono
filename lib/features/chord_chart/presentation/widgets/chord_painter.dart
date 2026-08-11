import 'package:flutter/material.dart';
import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';

import 'package:unisono/features/chord_chart/domain/nashville_converter.dart';

class ChordPainter extends CustomPainter {
  final ChordChart chart;
  final Color textColor;
  final bool useNashvilleNumbers;
  final String songKey;
  final String viewMode;

  ChordPainter({
    required this.chart, 
    required this.textColor,
    this.useNashvilleNumbers = false,
    this.songKey = 'C',
    this.viewMode = 'full',
  });

  @override
  void paint(Canvas canvas, Size size) {
    const chordStyle = TextStyle(
      color: Colors.blue,
      fontWeight: FontWeight.bold,
      fontSize: 16,
    );
    final lyricStyle = TextStyle(color: textColor, fontSize: 16);

    double yOffset = 0;

    for (final section in chart.sections) {
      if (section.title != null) {
        final titlePainter = TextPainter(
          text: TextSpan(
            text: section.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
          textDirection: TextDirection.ltr,
        );
        titlePainter.layout();
        titlePainter.paint(canvas, Offset(0, yOffset));
        yOffset += titlePainter.height + 8;
      }

      for (final line in section.lines) {
        // Draw chords
        if (line.chords.isNotEmpty && (viewMode == 'full' || viewMode == 'chords')) {
          for (final pos in line.chords) {
            String displayChord = pos.chord;
            if (useNashvilleNumbers) {
              displayChord = NashvilleConverter.toNashville(displayChord, songKey);
            }
            
            final chordPainter = TextPainter(
              text: TextSpan(text: displayChord, style: chordStyle),
              textDirection: TextDirection.ltr,
            );
            chordPainter.layout();

            // Very simple alignment logic: approximate 9 pixels per character
            double xOffset = pos.position * 9.0;
            chordPainter.paint(canvas, Offset(xOffset, yOffset));
          }
          yOffset += 20; // Height of chords
        }

        // Draw lyrics
        if (line.lyrics.isNotEmpty && (viewMode == 'full' || viewMode == 'lyrics')) {
          final lyricPainter = TextPainter(
            text: TextSpan(text: line.lyrics, style: lyricStyle),
            textDirection: TextDirection.ltr,
          );
          lyricPainter.layout();
          lyricPainter.paint(canvas, Offset(0, yOffset));
          yOffset += lyricPainter.height + 8;
        } else if (viewMode == 'full' || viewMode == 'lyrics') {
          yOffset += 8; // Spacer if no lyrics
        }
      }
      yOffset += 16; // Spacer between sections
    }
  }

  @override
  bool shouldRepaint(covariant ChordPainter oldDelegate) {
    return oldDelegate.chart != chart || 
           oldDelegate.useNashvilleNumbers != useNashvilleNumbers ||
           oldDelegate.songKey != songKey ||
           oldDelegate.viewMode != viewMode ||
           oldDelegate.textColor != textColor;
  }
}
