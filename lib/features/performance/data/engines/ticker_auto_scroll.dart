import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

class TickerAutoScroll {
  final ScrollController scrollController;
  final TickerProvider vsync;
  late final Ticker _ticker;
  
  double _pixelsPerSecond = 0.0;
  Duration _lastTick = Duration.zero;
  bool _isFirstTick = true;

  TickerAutoScroll({
    required this.vsync,
    required this.scrollController,
  }) {
    _ticker = vsync.createTicker(_onTick);
  }

  void _onTick(Duration elapsed) {
    if (_isFirstTick) {
      _lastTick = elapsed;
      _isFirstTick = false;
      return;
    }

    final delta = elapsed - _lastTick;
    _lastTick = elapsed;

    final pixelsToMove = (delta.inMilliseconds / 1000.0) * _pixelsPerSecond;
    if (pixelsToMove > 0 && scrollController.hasClients) {
      final newOffset = scrollController.offset + pixelsToMove;
      if (newOffset <= scrollController.position.maxScrollExtent) {
        scrollController.jumpTo(newOffset);
      } else {
        stop(); // Reached bottom
      }
    }
  }

  void start({required double pixelsPerSecond}) {
    _pixelsPerSecond = pixelsPerSecond;
    _isFirstTick = true;
    if (!_ticker.isTicking) {
      _ticker.start();
    }
  }

  void stop() {
    if (_ticker.isTicking) {
      _ticker.stop();
    }
    _isFirstTick = true;
  }

  void dispose() {
    _ticker.dispose();
  }
}
