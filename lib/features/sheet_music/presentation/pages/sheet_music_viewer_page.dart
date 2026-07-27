import 'dart:io';
import 'dart:convert';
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
      final extension = result.files.single.extension?.toLowerCase();
      String content;
      if (extension == 'mxl') {
        final bytes = await file.readAsBytes();
        content = 'mxl_base64:${base64Encode(bytes)}';
      } else {
        content = await file.readAsString();
      }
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
                    svgString: viewingState.pagesSvgContent.isNotEmpty
                        ? viewingState.pagesSvgContent[viewingState.currentPage - 1]
                        : '',
                    overlay: AnnotationOverlay(annotations: viewingState.annotations),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.chevron_left),
                              onPressed: viewingState.currentPage > 1
                                  ? () => context.read<SheetMusicBloc>().add(
                                        SheetMusicEvent.changePage(viewingState.currentPage - 1),
                                      )
                                  : null,
                            ),
                            Text(
                              'Page ${viewingState.currentPage} / ${viewingState.totalPages}',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            IconButton(
                              icon: const Icon(Icons.chevron_right),
                              onPressed: viewingState.currentPage < viewingState.totalPages
                                  ? () => context.read<SheetMusicBloc>().add(
                                        SheetMusicEvent.changePage(viewingState.currentPage + 1),
                                      )
                                  : null,
                            ),
                          ],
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
