import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/performance/data/engines/pedal_input_handler.dart';

void main() {
  group('Pedal Input Handler', () {
    test('trigger down action on PageDown key', () {
      bool downTriggered = false;
      final handler = PedalInputHandler(
        onDown: () => downTriggered = true,
        onUp: () {},
      );

      // Simulate PageDown key press
      final event = const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.pageDown,
        logicalKey: LogicalKeyboardKey.pageDown,
        timeStamp: Duration.zero,
      );

      handler.handleKeyEvent(event);

      expect(downTriggered, isTrue);
    });

    test('trigger up action on PageUp key', () {
      bool upTriggered = false;
      final handler = PedalInputHandler(
        onDown: () {},
        onUp: () => upTriggered = true,
      );

      // Simulate PageUp key press
      final event = const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.pageUp,
        logicalKey: LogicalKeyboardKey.pageUp,
        timeStamp: Duration.zero,
      );

      handler.handleKeyEvent(event);

      expect(upTriggered, isTrue);
    });
    
    test('trigger down action on ArrowDown key', () {
      bool downTriggered = false;
      final handler = PedalInputHandler(
        onDown: () => downTriggered = true,
        onUp: () {},
      );

      final event = const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.arrowDown,
        logicalKey: LogicalKeyboardKey.arrowDown,
        timeStamp: Duration.zero,
      );

      handler.handleKeyEvent(event);

      expect(downTriggered, isTrue);
    });
  });
}
