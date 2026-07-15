import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/performance/data/engines/ticker_auto_scroll.dart';

void main() {
  group('Scroll Performance Engine', () {
    testWidgets('auto-scroll engine ticks linearly without jumps', (WidgetTester tester) async {
      final scrollController = ScrollController();
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ListView.builder(
            controller: scrollController,
            itemCount: 100,
            itemBuilder: (context, index) => SizedBox(height: 50, child: Text('Item $index')),
          ),
        ),
      ));

      final autoScroll = TickerAutoScroll(
        vsync: tester,
        scrollController: scrollController,
      );

      autoScroll.start(pixelsPerSecond: 50.0);
      
      // Initialize ticker
      await tester.pump(const Duration(milliseconds: 16));
      
      // Advance by 1 second
      await tester.pump(const Duration(seconds: 1));
      
      expect(scrollController.offset, closeTo(50.0, 1.0));
      
      // Advance by another 1 second
      await tester.pump(const Duration(seconds: 1));
      
      expect(scrollController.offset, closeTo(100.0, 1.0));
      
      autoScroll.stop();
      autoScroll.dispose();
    });
  });
}
