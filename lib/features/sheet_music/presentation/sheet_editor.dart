import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/sheet_music_bloc.dart';
import 'bloc/sheet_music_event.dart';
import 'bloc/sheet_music_state.dart';
import 'widgets/notemus_viewer.dart';

class SheetEditor extends StatefulWidget {
  final String songId;
  final String initialMei;

  const SheetEditor({
    super.key,
    required this.songId,
    required this.initialMei,
  });

  @override
  State<SheetEditor> createState() => _SheetEditorState();
}

class _SheetEditorState extends State<SheetEditor> {
  late String currentMei;

  @override
  void initState() {
    super.initState();
    currentMei = widget.initialMei;
    context.read<SheetMusicBloc>().add(
      SheetMusicEvent.loadFileContent(widget.songId, currentMei),
    );
  }

  void _onToolbarAction(String action) {
    // Basic demonstration of mutating MEI. 
    // In a full implementation, you would parse the MEI XML, mutate the DOM, and re-serialize.
    // For now, we'll just show a snackbar as flutter_notemus interaction is complex.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Action: $action')),
    );
  }

  void _save() {
    // TODO: Save mutated MEI back to SongFormats table via repository
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved locally')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sheet Music Editor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _save,
          ),
        ],
      ),
      body: Column(
        children: [
          // Toolbar
          Container(
            color: Theme.of(context).colorScheme.surfaceVariant,
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.music_note),
                    tooltip: 'Add Note',
                    onPressed: () => _onToolbarAction('add_note'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.stop),
                    tooltip: 'Add Rest',
                    onPressed: () => _onToolbarAction('add_rest'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.straighten),
                    tooltip: 'Tie',
                    onPressed: () => _onToolbarAction('add_tie'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.volume_up),
                    tooltip: 'Dynamics',
                    onPressed: () => _onToolbarAction('add_dynamics'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<SheetMusicBloc, SheetMusicState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: CircularProgressIndicator()),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  viewing: (sheetId, meiData, zoom, split, secZoom, annotations) {
                    return GestureDetector(
                      onTapUp: (details) {
                        _onToolbarAction('tapped_at_${details.localPosition}');
                      },
                      child: NotemusViewer(
                        meiData: meiData,
                        zoomLevel: zoom,
                      ),
                    );
                  },
                  error: (msg) => Center(child: Text('Error: $msg', style: const TextStyle(color: Colors.red))),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
