import 'package:flutter/material.dart';

class SongDetailPage extends StatelessWidget {
  final String songId;

  const SongDetailPage({super.key, required this.songId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Song Viewer'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Viewing song: $songId'),
            const SizedBox(height: 16),
            const Text('(Song rendering engine will be integrated in Phase 4)'),
          ],
        ),
      ),
    );
  }
}
