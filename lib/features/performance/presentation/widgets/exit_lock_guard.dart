import 'package:flutter/material.dart';
import 'package:unisono/core/widgets/performance_exit_button.dart';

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
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        Positioned(
          top: 16,
          right: 16,
          child: PerformanceExitButton(
            onExit: widget.onExit,
          ),
        ),
      ],
    );
  }
}
