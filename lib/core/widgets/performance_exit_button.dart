import 'package:flutter/material.dart';

class PerformanceExitButton extends StatefulWidget {
  final VoidCallback onExit;
  final Duration requiredDuration;

  const PerformanceExitButton({
    super.key,
    required this.onExit,
    this.requiredDuration = const Duration(seconds: 3),
  });

  @override
  State<PerformanceExitButton> createState() => _PerformanceExitButtonState();
}

class _PerformanceExitButtonState extends State<PerformanceExitButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.requiredDuration,
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onExit();
        _controller.reset();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _handleTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return SizedBox(
                  width: 48,
                  height: 48,
                  child: CircularProgressIndicator(
                    value: _controller.value,
                    color: Colors.red,
                    strokeWidth: 3,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
