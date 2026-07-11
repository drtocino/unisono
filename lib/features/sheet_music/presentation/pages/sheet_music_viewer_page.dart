import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:file_picker/file_picker.dart';

import '../bloc/sheet_music_bloc.dart';
import '../bloc/sheet_music_event.dart';
import '../bloc/sheet_music_state.dart';
import '../widgets/sheet_music_canvas.dart';
import '../widgets/annotation_overlay.dart';

class SheetMusicViewerPage extends StatelessWidget {
  const SheetMusicViewerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<SheetMusicBloc>(),
      child: const _SheetMusicViewerView(),
    );
  }
}

class _SheetMusicViewerView extends StatelessWidget {
  const _SheetMusicViewerView();

  Future<void> _pickFile(BuildContext context) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xml', 'musicxml', 'mxl', 'mei'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final content = await file.readAsString();
      if (context.mounted) {
        context.read<SheetMusicBloc>().add(
          SheetMusicEvent.loadFileContent('local_${DateTime.now().millisecondsSinceEpoch}', content),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sheet Music'),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_open),
            onPressed: () => _pickFile(context),
          ),
        ],
      ),
      body: BlocBuilder<SheetMusicBloc, SheetMusicState>(
        builder: (context, state) {
          return state.map(
            initial: (_) => const Center(
              child: Text('Tap the folder icon to import sheet music (MusicXML/MEI).'),
            ),
            loading: (_) => const Center(
              child: CircularProgressIndicator(),
            ),
            viewing: (viewingState) {
              return Stack(
                children: [
                  SheetMusicCanvas(
                    svgString: viewingState.svgContent,
                    overlay: AnnotationOverlay(annotations: viewingState.annotations),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Page ${viewingState.currentPage} / ${viewingState.totalPages}',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
            error: (errorState) => Center(
              child: Text(
                'Error: ${errorState.message}',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        },
      ),
    );
  }
}
