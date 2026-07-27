import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Test SVG parsing and rendering', (WidgetTester tester) async {
    // 1. A very simple verovio-like SVG
    const svgStr = '''
<svg width="2100px" height="2970px" viewBox="0 0 2100 2970" xmlns="http://www.w3.org/2000/svg">
  <g class="page-margin">
    <g class="system">
      <path d="M100 100 L 200 100" stroke="currentColor" fill="currentColor"/>
    </g>
  </g>
</svg>
    ''';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: InteractiveViewer(
            constrained: false,
            child: Stack(
              children: [
                Container(
                  color: Colors.white,
                  child: SvgPicture.string(
                    svgStr,
                    width: 2100,
                    height: 2970,
                    colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // See if the SvgPicture rendered
    final svgFinder = find.byType(SvgPicture);
    expect(svgFinder, findsOneWidget);
    
    // Check if there are any exceptions during pumping
    print('Test passed successfully if no exceptions were thrown.');
  });
}
