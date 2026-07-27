import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/chord_chart/presentation/widgets/chord_painter.dart';
import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';

void main() {
  group('ChordChartRenderer Golden Tests', () {
    testWidgets('renders a simple chord chart correctly', (
      WidgetTester tester,
    ) async {
      // We will set up a dummy chart and render it using a CustomPaint
      final chart = ChordChart(
        sections: [
          Section(
            title: 'Verse 1',
            lines: [
              ChordLine(
                lyrics: 'Amazing grace, how sweet the sound',
                chords: [
                  ChordPosition(chord: 'C', position: 0),
                  ChordPosition(chord: 'Am', position: 15),
                ],
              ),
            ],
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 400,
                height: 200,
                child: CustomPaint(
                  key: const Key('chord_painter'),
                  painter: ChordPainter(chart: chart, textColor: Colors.black),
                ),
              ),
            ),
          ),
        ),
      );

      // Verify the widget tree
      expect(find.byKey(const Key('chord_painter')), findsOneWidget);

      // Golden test assertion (will fail if chord_chart_simple.png doesn't exist or differ)
      await expectLater(
        find.byKey(const Key('chord_painter')),
        matchesGoldenFile('goldens/chord_chart_simple.png'),
      );
    });
  });
}
