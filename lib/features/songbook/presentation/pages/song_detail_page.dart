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
        child: Text('Viewing song: $songId\n(Verovio viewer integration goes here)'),
      ),
    );
  }
}
