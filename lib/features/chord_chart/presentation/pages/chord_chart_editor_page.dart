import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../bloc/chord_chart_bloc.dart';
import '../widgets/chord_editor.dart';

class ChordChartEditorPage extends StatelessWidget {
  final String songId;
  final String initialContent;

  const ChordChartEditorPage({
    super.key,
    required this.songId,
    required this.initialContent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<ChordChartBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Chord Chart'),
          actions: [
            Builder(
              builder: (ctx) {
                return IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: () {
                    final state = ctx.read<ChordChartBloc>().state;
                    state.maybeWhen(
                      editing: (songId, rawText, _, __, ___, ____, _____) {
                        // Save to repository (implemented later)
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Saved locally')),
                        );
                        Navigator.pop(context);
                      },
                      orElse: () {},
                    );
                  },
                );
              },
            ),
          ],
        ),
        body: ChordEditor(
          songId: songId,
          initialText: initialContent.isEmpty ? '# Verse 1\nC' : initialContent,
        ),
      ),
    );
  }
}
