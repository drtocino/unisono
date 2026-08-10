import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' as fpdart;
import 'package:go_router/go_router.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/domain/entities/song_format.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';
import 'package:unisono/features/chord_chart/presentation/widgets/chord_editor.dart';
import 'package:unisono/features/chord_chart/presentation/bloc/chord_chart_bloc.dart';
import 'package:unisono/features/lyrics/presentation/widgets/lyric_editor_field.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_bloc.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_state.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_event.dart';
import 'package:unisono/features/sheet_music/presentation/widgets/sheet_music_canvas.dart';
import 'package:unisono/features/performance/presentation/bloc/performance_bloc.dart';
import 'package:unisono/features/performance/data/engines/ticker_auto_scroll.dart';
import 'package:unisono/features/performance/data/engines/pedal_input_handler.dart';
import 'package:unisono/features/performance/presentation/widgets/exit_lock_guard.dart';
import 'package:unisono/app/injection.dart';

class PerformancePage extends StatefulWidget {
  final List<Song> setlist;

  const PerformancePage({super.key, required this.setlist});

  @override
  State<PerformancePage> createState() => _PerformancePageState();
}

class _PerformancePageState extends State<PerformancePage> with SingleTickerProviderStateMixin {
  late final PerformanceBloc _bloc;
  late final ScrollController _scrollController;
  late final TickerAutoScroll _autoScroll;
  late final PedalInputHandler _pedalHandler;
  final FocusNode _focusNode = FocusNode();
  
  Future<fpdart.Either<String, List<SongFormat>>>? _formatsFuture;
  String? _lastSongId;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<PerformanceBloc>()..add(PerformanceEvent.start(widget.setlist));
    _scrollController = ScrollController();
    _autoScroll = TickerAutoScroll(
      vsync: this,
      scrollController: _scrollController,
    );
    _pedalHandler = PedalInputHandler(
      onDown: () {
        // Implement pedal down (e.g. scroll down or next song)
        _bloc.add(const PerformanceEvent.nextSong());
      },
      onUp: () {
        // Implement pedal up (e.g. scroll up or previous song)
        _bloc.add(const PerformanceEvent.previousSong());
      },
    );
  }

  @override
  void dispose() {
    _autoScroll.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BlocConsumer<PerformanceBloc, PerformanceState>(
        listener: (context, state) {
          state.mapOrNull(
            initial: (_) => context.pop(),
            active: (activeState) {
              if (activeState.isScrolling) {
                _autoScroll.start(pixelsPerSecond: activeState.scrollSpeed);
              } else {
                _autoScroll.stop();
              }
            },
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const Scaffold(backgroundColor: Colors.black),
            loading: () => const Scaffold(
              backgroundColor: Colors.black,
              body: Center(child: CircularProgressIndicator(color: Colors.white)),
            ),
            error: (msg) => Scaffold(
              backgroundColor: Colors.black,
              body: Center(child: Text('Error: $msg', style: const TextStyle(color: Colors.red))),
            ),
            active: (setlist, currentIndex, isScrolling, scrollSpeed) {
              final song = setlist[currentIndex];

              return ExitLockGuard(
                onExit: () => _bloc.add(const PerformanceEvent.exitMode()),
                child: Scaffold(
                  backgroundColor: Colors.black,
                  body: Focus(
                    autofocus: true,
                    focusNode: _focusNode,
                    onKeyEvent: (node, event) {
                      _pedalHandler.handleKeyEvent(event);
                      return KeyEventResult.handled;
                    },
                    child: SafeArea(
                      child: Stack(
                        children: [
                          ListView(
                            controller: _scrollController,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                            children: [
                              Text(
                                song.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (song.artist != null)
                                Text(
                                  song.artist!,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              const SizedBox(height: 8),
                              Builder(
                                builder: (context) {
                                  if (_lastSongId != song.id) {
                                    _lastSongId = song.id;
                                    _formatsFuture = getIt<SongRepository>().getSongFormats(song.id);
                                  }
                                  return FutureBuilder<fpdart.Either<String, List<SongFormat>>>(
                                    future: _formatsFuture,
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState == ConnectionState.waiting) {
                                        return const Center(child: CircularProgressIndicator(color: Colors.white));
                                      }
                                      if (snapshot.hasData) {
                                        return snapshot.data!.fold(
                                          (l) => Text('Error loading formats: $l', style: const TextStyle(color: Colors.red)),
                                          (formats) {
                                            if (formats.isEmpty) {
                                              return Text(
                                                '[No formats available for ${song.title}]',
                                                style: const TextStyle(color: Colors.white, fontSize: 24, height: 1.5),
                                              );
                                            }
                                            final format = formats.first; // Display the first format by default
                                            switch (format.formatType) {
                                              case 'chord_chart':
                                                return BlocProvider(
                                                  create: (_) => getIt<ChordChartBloc>(),
                                                  child: AbsorbPointer(
                                                    child: SizedBox(
                                                      height: 2000,
                                                      child: ChordEditor(
                                                        songId: song.id,
                                                        initialText: format.content,
                                                        readOnly: true,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              case 'lyrics':
                                                return AbsorbPointer(
                                                  child: LyricEditorField(initialText: format.content),
                                                );
                                              case 'sheet_music':
                                                return BlocProvider(
                                                  create: (_) => getIt<SheetMusicBloc>()..add(SheetMusicEvent.loadFileContent(format.songId, format.content)),
                                                  child: BlocBuilder<SheetMusicBloc, SheetMusicState>(
                                                    builder: (context, sheetState) {
                                                      return sheetState.maybeMap(
                                                        viewing: (viewingState) => SizedBox(
                                                          height: 800,
                                                          child: SheetMusicCanvas(
                                                            svgString: viewingState.pagesSvgContent.isNotEmpty
                                                                ? viewingState.pagesSvgContent[viewingState.currentPage - 1]
                                                                : '',
                                                          ),
                                                        ),
                                                        loading: (_) => const Center(child: CircularProgressIndicator(color: Colors.white)),
                                                        error: (e) => Center(child: Text('Error: ${e.message}', style: const TextStyle(color: Colors.red))),
                                                        orElse: () => const SizedBox.shrink(),
                                                      );
                                                    },
                                                  ),
                                                );
                                              default:
                                                return Text('Unsupported format: ${format.formatType}', style: const TextStyle(color: Colors.white));
                                            }
                                          }
                                        );
                                      }
                                      return const SizedBox.shrink();
                                    },
                                  );
                                },
                              ),
                              // Extra space at bottom to scroll past
                              const SizedBox(height: 500),
                            ],
                          ),
                          // Prev/Next Navigation Overlay
                          Positioned(
                            bottom: 16,
                            left: 16,
                            child: Row(
                              children: [
                                if (currentIndex > 0)
                                  FloatingActionButton(
                                    heroTag: 'prev',
                                    backgroundColor: Colors.white24,
                                    onPressed: () => _bloc.add(const PerformanceEvent.previousSong()),
                                    child: const Icon(Icons.skip_previous, color: Colors.white),
                                  ),
                                const SizedBox(width: 16),
                                if (currentIndex < setlist.length - 1)
                                  FloatingActionButton(
                                    heroTag: 'next',
                                    backgroundColor: Colors.white24,
                                    onPressed: () => _bloc.add(const PerformanceEvent.nextSong()),
                                    child: const Icon(Icons.skip_next, color: Colors.white),
                                  ),
                              ],
                            ),
                          ),
                          // Controls overlay (could be hidden or faded out)
                          Positioned(
                            bottom: 16,
                            right: 16,
                            child: FloatingActionButton(
                              backgroundColor: Colors.white24,
                              onPressed: () {
                                _bloc.add(const PerformanceEvent.toggleScroll());
                              },
                              child: Icon(
                                isScrolling ? Icons.pause : Icons.play_arrow,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Text(
                              '${currentIndex + 1} / ${setlist.length}',
                              style: const TextStyle(color: Colors.white54, fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
