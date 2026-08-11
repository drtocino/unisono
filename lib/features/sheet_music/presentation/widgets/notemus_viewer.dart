import 'package:flutter/material.dart';
import 'package:flutter_notemus/flutter_notemus.dart';

class NotemusViewer extends StatelessWidget {
  final String meiData;
  final double zoomLevel;

  const NotemusViewer({
    super.key,
    required this.meiData,
    this.zoomLevel = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    // Note: Wrapping the flutter_notemus rendering logic here.
    // Replace with the exact flutter_notemus widget if the API differs.
    return Transform.scale(
      scale: zoomLevel,
      child: Center(
        child: MusicScore(
          staff: MEIParser.parseMEI(meiData),
        ),
      ),
    );
  }
}
