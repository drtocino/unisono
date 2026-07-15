import 'package:flutter/material.dart';

class ExitLockGuard extends StatefulWidget {
  final Widget child;
  final VoidCallback onExit;

  const ExitLockGuard({
    super.key,
    required this.child,
    required this.onExit,
  });

  @override
  State<ExitLockGuard> createState() => _ExitLockGuardState();
}

class _ExitLockGuardState extends State<ExitLockGuard> {
  bool _isUnlocked = false;
  bool _showUnlockOverlay = false;

  void _handleLongPress() {
    if (!_isUnlocked) {
      setState(() {
        _showUnlockOverlay = true;
      });
    }
  }

  void _handleSwipeUp(DragEndDetails details) {
    if (_showUnlockOverlay && details.primaryVelocity != null && details.primaryVelocity! < 0) {
      setState(() {
        _isUnlocked = true;
        _showUnlockOverlay = false;
      });
      widget.onExit();
    }
  }

  void _cancelUnlock() {
    if (_showUnlockOverlay) {
      setState(() {
        _showUnlockOverlay = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: _handleLongPress,
      onVerticalDragEnd: _handleSwipeUp,
      onTap: _cancelUnlock,
      behavior: HitTestBehavior.translucent,
      child: Stack(
        children: [
          widget.child,
          if (_showUnlockOverlay)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.8),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.lock_open,
                        color: Colors.white,
                        size: 64,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Swipe Up to Exit',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 48),
                      Icon(
                        Icons.keyboard_arrow_up,
                        color: Colors.white.withOpacity(0.5),
                        size: 48,
                      ),
                      Icon(
                        Icons.keyboard_arrow_up,
                        color: Colors.white.withOpacity(0.8),
                        size: 48,
                      ),
                      const Icon(
                        Icons.keyboard_arrow_up,
                        color: Colors.white,
                        size: 48,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
