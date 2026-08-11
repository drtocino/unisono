import 'package:flutter/material.dart';
import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';
import 'package:unisono/features/chord_chart/domain/nashville_converter.dart';

class ChordAlignmentRenderer extends CustomPainter {
  final ChordChart chart;
  final Color textColor;
  final bool useNashvilleNumbers;
  final String songKey;
  final String viewMode;

  ChordAlignmentRenderer({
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
        final showChords = viewMode == 'full' || viewMode == 'chords';
        final showLyrics = viewMode == 'full' || viewMode == 'lyrics';

        if (showChords && line.chords.isNotEmpty && !showLyrics) {
          // Render only chords, space them evenly or just sequentially
          double xOffset = 0;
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
            chordPainter.paint(canvas, Offset(xOffset, yOffset));
            xOffset += chordPainter.width + 16; // 16px spacing between chords
          }
          yOffset += 20;
        } else if (showLyrics && line.lyrics.isNotEmpty && !showChords) {
          // Render only lyrics
          final lyricPainter = TextPainter(
            text: TextSpan(text: line.lyrics, style: lyricStyle),
            textDirection: TextDirection.ltr,
          );
          lyricPainter.layout();
          lyricPainter.paint(canvas, Offset(0, yOffset));
          yOffset += lyricPainter.height + 8;
        } else if (showChords && showLyrics) {
          // Render both, perfectly aligned!
          // We calculate the X offset of each character in the lyrics
          double textHeight = 0;

          if (line.lyrics.isNotEmpty) {
            final lyricPainter = TextPainter(
              text: TextSpan(text: line.lyrics, style: lyricStyle),
              textDirection: TextDirection.ltr,
            );
            lyricPainter.layout();
            lyricPainter.paint(canvas, Offset(0, yOffset + 20)); // shift down by 20 for chords
            textHeight = lyricPainter.height;

            if (line.chords.isNotEmpty) {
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

                // To align perfectly, we measure the text up to the character position
                String sub = line.lyrics.substring(0, pos.position.clamp(0, line.lyrics.length));
                final subPainter = TextPainter(
                  text: TextSpan(text: sub, style: lyricStyle),
                  textDirection: TextDirection.ltr,
                );
                subPainter.layout();
                
                chordPainter.paint(canvas, Offset(subPainter.width, yOffset));
              }
            }
          } else {
             // Line has chords but no lyrics
             if (line.chords.isNotEmpty) {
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
                  // Fallback alignment for chord-only line
                  double xOffset = pos.position * 9.0;
                  chordPainter.paint(canvas, Offset(xOffset, yOffset));
                }
             }
          }
          yOffset += 20 + textHeight + 8;
        } else {
          yOffset += 8; // empty line
        }
      }
      yOffset += 16; // Spacer between sections
    }
  }

  @override
  bool shouldRepaint(covariant ChordAlignmentRenderer oldDelegate) {
    return oldDelegate.chart != chart ||
        oldDelegate.useNashvilleNumbers != useNashvilleNumbers ||
        oldDelegate.songKey != songKey ||
        oldDelegate.viewMode != viewMode ||
        oldDelegate.textColor != textColor;
  }
}
