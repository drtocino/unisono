import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SheetMusicCanvas extends StatelessWidget {
  final String svgString;
  final Widget? overlay;

  const SheetMusicCanvas({
    super.key,
    required this.svgString,
    this.overlay,
  });

  @override
  Widget build(BuildContext context) {
    // SvgPicture requires a Uint8List representation if we use SvgPicture.memory, 
    // or we can use SvgPicture.string.
    return InteractiveViewer(
      minScale: 0.5,
      maxScale: 4.0,
      constrained: false,
      boundaryMargin: const EdgeInsets.all(double.infinity),
      child: Stack(
        children: [
          SvgPicture.string(
            svgString,
            placeholderBuilder: (context) => const CircularProgressIndicator(),
          ),
          if (overlay != null)
            Positioned.fill(
              child: overlay!,
            ),
        ],
      ),
    );
  }
}
