import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:file_picker/file_picker.dart';

import '../bloc/sheet_music_bloc.dart';
import '../bloc/sheet_music_event.dart';
import '../bloc/sheet_music_state.dart';
import '../widgets/notemus_viewer.dart';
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
              return Column(
                children: [
                  // Toolbar for View Controls
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    color: Theme.of(context).cardColor,
                    child: Row(
                      children: [
                        const Text('Zoom:'),
                        Expanded(
                          child: Slider(
                            value: viewingState.zoomLevel,
                            min: 0.25,
                            max: 4.0,
                            onChanged: (val) {
                              context.read<SheetMusicBloc>().add(SheetMusicEvent.changeZoom(val));
                            },
                          ),
                        ),
                        IconButton(
                          icon: Icon(viewingState.isSplitViewEnabled ? Icons.splitscreen : Icons.splitscreen_outlined),
                          tooltip: 'Toggle Split View',
                          onPressed: () {
                            context.read<SheetMusicBloc>().add(const SheetMusicEvent.toggleSplitView());
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: viewingState.isSplitViewEnabled
                        ? Row(
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    NotemusViewer(
                                      meiData: viewingState.meiData,
                                      zoomLevel: viewingState.zoomLevel,
                                    ),
                                    AnnotationOverlay(annotations: viewingState.annotations),
                                  ],
                                ),
                              ),
                              const VerticalDivider(width: 1),
                              Expanded(
                                child: Column(
                                  children: [
                                    Slider(
                                      value: viewingState.splitViewSecondaryZoom,
                                      min: 0.25,
                                      max: 4.0,
                                      onChanged: (val) {
                                        context.read<SheetMusicBloc>().add(SheetMusicEvent.changeSecondaryZoom(val));
                                      },
                                    ),
                                    Expanded(
                                      child: NotemusViewer(
                                        meiData: viewingState.meiData,
                                        zoomLevel: viewingState.splitViewSecondaryZoom,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Stack(
                            children: [
                              NotemusViewer(
                                meiData: viewingState.meiData,
                                zoomLevel: viewingState.zoomLevel,
                              ),
                              AnnotationOverlay(annotations: viewingState.annotations),
                            ],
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
