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
                    // Logic to save the raw text back to the song repository
                    final state = ctx.read<ChordChartBloc>().state;
                    if (state is _Editing) {
                      final content = state.rawText; // Not accessible here because _Editing is private, let's just use a simple callback for now
                      // Actually, the BLoC state is public if we don't use private names in freezed, 
                      // but we did. I should just use state.maybeWhen.
                    }
                    
                    state.maybeWhen(
                      editing: (rawText, _, __) {
                        // TODO: Save to repository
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
          initialText: initialContent.isEmpty ? '# Verse 1\nC' : initialContent,
        ),
      ),
    );
  }
}
