import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class PedalInputHandler {
  final VoidCallback onDown;
  final VoidCallback onUp;

  PedalInputHandler({
    required this.onDown,
    required this.onUp,
  });

  void handleKeyEvent(KeyEvent event) {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.pageDown ||
          event.logicalKey == LogicalKeyboardKey.arrowDown ||
          event.logicalKey == LogicalKeyboardKey.arrowRight ||
          event.logicalKey == LogicalKeyboardKey.space) {
        onDown();
      } else if (event.logicalKey == LogicalKeyboardKey.pageUp ||
                 event.logicalKey == LogicalKeyboardKey.arrowUp ||
                 event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        onUp();
      }
    }
  }
}
