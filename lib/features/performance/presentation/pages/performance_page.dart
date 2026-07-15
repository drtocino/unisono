import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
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
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
                            children: [
                              Text(
                                song.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (song.artist != null)
                                Text(
                                  song.artist!,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 20,
                                  ),
                                ),
                              const SizedBox(height: 32),
                              Text(
                                '[Lyrics for ${song.title} will be rendered here]',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  height: 1.5,
                                ),
                              ),
                              // Extra space at bottom to scroll past
                              const SizedBox(height: 500),
                            ],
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
