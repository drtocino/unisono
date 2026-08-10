import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:file_picker/file_picker.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/domain/entities/song_format.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';
import 'package:unisono/features/chord_chart/presentation/bloc/chord_chart_bloc.dart';
import 'package:unisono/features/chord_chart/presentation/widgets/chord_editor.dart';
import 'package:unisono/features/lyrics/presentation/bloc/lyric_bloc.dart';
import 'package:unisono/features/lyrics/presentation/widgets/lyric_editor_field.dart';
import 'package:unisono/features/lyrics/presentation/widgets/lyric_section_navigator.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_bloc.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_event.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_state.dart';
import 'package:unisono/features/sheet_music/presentation/widgets/sheet_music_canvas.dart';
import 'package:unisono/features/sheet_music/presentation/widgets/annotation_overlay.dart';
import 'package:unisono/features/song_linking/presentation/widgets/link_formats_dialog.dart';
import 'package:unisono/features/song_linking/domain/usecases/link_formats.dart';

class SongDetailPage extends StatelessWidget {
  final String songId;

  const SongDetailPage({super.key, required this.songId});

  @override
  Widget build(BuildContext context) {
    return _SongDetailLoader(songId: songId);
  }
}

class _SongDetailLoader extends StatefulWidget {
  final String songId;

  const _SongDetailLoader({required this.songId});

  @override
  State<_SongDetailLoader> createState() => _SongDetailLoaderState();
}

class _SongDetailLoaderState extends State<_SongDetailLoader>
    with SingleTickerProviderStateMixin {
  late final SongRepository _repo;
  Song? _song;
  List<SongFormat> _formats = [];
  String? _error;
  late TabController _tabController;
  bool _loading = true;
  bool _isChordReadOnly = false;

  @override
  void initState() {
    super.initState();
    _repo = GetIt.I<SongRepository>();
    _load();
  }

  Future<void> _load() async {
    final songResult = await _repo.getSongById(widget.songId);
    final formatsResult = await _repo.getSongFormats(widget.songId);

    if (!mounted) return;

    songResult.fold(
      (err) => setState(() {
        _error = err;
        _loading = false;
      }),
      (song) {
        formatsResult.fold(
          (err) => setState(() {
            _error = err;
            _loading = false;
          }),
          (formats) {
            // Preferred display order
            final order = ['chord_chart', 'lyrics', 'sheet_music'];
            formats.sort((a, b) {
              final ai = order.indexOf(a.formatType);
              final bi = order.indexOf(b.formatType);
              return (ai == -1 ? 99 : ai).compareTo(bi == -1 ? 99 : bi);
            });

            _tabController = TabController(
              length: formats.isNotEmpty ? formats.length : 1,
              vsync: this,
            );
            _tabController.addListener(() {
              if (mounted) setState(() {});
            });

            setState(() {
              _song = song;
              _formats = formats;
              _loading = false;
            });
          },
        );
      },
    );
  }

  Future<void> _pickSheetMusicFile(BuildContext context, SongFormat format) async {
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

      // Save to repository
      await _repo.updateSongFormat(
        songId: format.songId,
        formatType: format.formatType,
        content: content,
      );

      // Reload song data
      if (mounted) {
        _load();
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatLabel(String type) {
    switch (type) {
      case 'chord_chart':
        return 'Chords';
      case 'lyrics':
        return 'Lyrics';
      case 'sheet_music':
        return 'Sheet Music';
      default:
        return type.toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Song')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Song')),
        body: Center(
          child: Text(
            'Error: $_error',
            style: const TextStyle(color: Colors.red),
          ),
        ),
      );
    }

    final song = _song!;

    if (_formats.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(song.title)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.music_note, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              const Text(
                'No content yet.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              const Text('Add a format from the library to get started.'),
            ],
          ),
        ),
      );
    }

    return DefaultTabController(
      length: _formats.length,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                song.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (song.artist != null)
                Text(
                  song.artist!,
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
            ],
          ),
          actions: [
            if (_formats.isNotEmpty &&
                _formats[_tabController.index].formatType == 'chord_chart')
              IconButton(
                icon: Icon(_isChordReadOnly ? Icons.edit : Icons.visibility),
                tooltip: _isChordReadOnly ? 'Edit Mode' : 'View Mode',
                onPressed: () {
                  setState(() {
                    _isChordReadOnly = !_isChordReadOnly;
                  });
                },
              ),
            if (_formats.isNotEmpty &&
                _formats[_tabController.index].formatType == 'sheet_music')
              IconButton(
                icon: const Icon(Icons.folder_open),
                tooltip: 'Import Sheet Music',
                onPressed: () => _pickSheetMusicFile(context, _formats[_tabController.index]),
              ),
            IconButton(
              icon: const Icon(Icons.link),
              tooltip: 'Link Formats',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => LinkFormatsDialog(
                    currentSongId: widget.songId,
                    onLink: (linkedSongId) async {
                      final usecase = GetIt.I<LinkFormats>();
                      final result = await usecase(widget.songId, linkedSongId);
                      
                      result.fold(
                        (err) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error linking: $err')),
                            );
                          }
                        },
                        (_) {
                          if (context.mounted) {
                            _load();
                          }
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ],
          bottom: _formats.length > 1
              ? TabBar(
                  controller: _tabController,
                  tabs: _formats
                      .map((f) => Tab(text: _formatLabel(f.formatType)))
                      .toList(),
                )
              : null,
        ),
        body: TabBarView(
          controller: _tabController,
          children: _formats.map((format) => _buildViewer(format)).toList(),
        ),
      ),
    );
  }

  Widget _buildViewer(SongFormat format) {
    switch (format.formatType) {
      case 'chord_chart':
        // Embed ChordEditor widget directly to avoid a nested Scaffold
        return BlocProvider(
          create: (_) => GetIt.I<ChordChartBloc>(),
          child: ChordEditor(
            songId: widget.songId,
            initialText: format.content.isEmpty
                ? '# Verse 1\nC'
                : format.content,
            readOnly: _isChordReadOnly,
          ),
        );

      case 'lyrics':
        // Embed lyric widgets directly to avoid the LyricEditorPage Scaffold/AppBar
        return BlocProvider(
          create: (_) => GetIt.I<LyricBloc>()
            ..add(
              LyricEvent.loadSheet(
                songId: format.songId,
                rawText: format.content,
              ),
            ),
          child: Column(
            children: [
              const LyricSectionNavigator(),
              Expanded(child: LyricEditorField(initialText: format.content)),
            ],
          ),
        );

      case 'sheet_music':
        // Embed the sheet music body without the file picker AppBar
        return BlocProvider(
          create: (_) => GetIt.I<SheetMusicBloc>()
            ..add(
              SheetMusicEvent.loadFileContent(format.songId, format.content),
            ),
          child: BlocBuilder<SheetMusicBloc, SheetMusicState>(
            builder: (context, state) {
              return state.map(
                initial: (_) => const Center(
                  child: Text(
                    'Tap the \u{1F4C2} icon in the top bar to import a MusicXML or MEI file.',
                  ),
                ),
                loading: (_) =>
                    const Center(child: CircularProgressIndicator()),
                viewing: (viewingState) => Stack(
                  children: [
                    SheetMusicCanvas(
                      svgString: viewingState.pagesSvgContent.isNotEmpty
                          ? viewingState
                                .pagesSvgContent[viewingState.currentPage - 1]
                          : '',
                      overlay: AnnotationOverlay(
                        annotations: viewingState.annotations,
                      ),
                    ),
                    Positioned(
                      bottom: 16,
                      right: 16,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 4.0,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chevron_left),
                                onPressed: viewingState.currentPage > 1
                                    ? () => context.read<SheetMusicBloc>().add(
                                        SheetMusicEvent.changePage(
                                          viewingState.currentPage - 1,
                                        ),
                                      )
                                    : null,
                              ),
                              Text(
                                'Page ${viewingState.currentPage} / ${viewingState.totalPages}',
                              ),
                              IconButton(
                                icon: const Icon(Icons.chevron_right),
                                onPressed:
                                    viewingState.currentPage <
                                        viewingState.totalPages
                                    ? () => context.read<SheetMusicBloc>().add(
                                        SheetMusicEvent.changePage(
                                          viewingState.currentPage + 1,
                                        ),
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                error: (e) => Center(
                  child: Text(
                    'Error: ${e.message}',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              );
            },
          ),
        );

      default:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SelectableText(
              format.content,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
          ),
        );
    }
  }
}
