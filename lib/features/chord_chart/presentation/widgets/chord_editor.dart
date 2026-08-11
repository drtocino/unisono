import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chord_chart_bloc.dart';
import 'chord_alignment_renderer.dart';

class ChordEditor extends StatefulWidget {
  final String songId;
  final String initialText;
  final bool readOnly;
  final String songKey;

  const ChordEditor({
    super.key,
    required this.songId,
    required this.initialText,
    this.readOnly = false,
    this.songKey = 'C',
  });

  @override
  State<ChordEditor> createState() => _ChordEditorState();
}

class _ChordEditorState extends State<ChordEditor> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
    context.read<ChordChartBloc>().add(
      ChordChartEvent.loadChart(widget.songId, widget.initialText, songKey: widget.songKey),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Toolbar for transposition
        Container(
          padding: const EdgeInsets.all(8.0),
          color: Theme.of(context).colorScheme.surfaceVariant,
          child: Row(
            children: [
              const Text('Transpose: '),
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () => context.read<ChordChartBloc>().add(
                  const ChordChartEvent.transpose(-1),
                ),
              ),
              BlocBuilder<ChordChartBloc, ChordChartState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    editing: (songId, rawText, parsedChart, steps, nashville, viewMode, key) => Text(
                      steps > 0 ? '+$steps' : '$steps',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    orElse: () => const Text('0'),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => context.read<ChordChartBloc>().add(
                  const ChordChartEvent.transpose(1),
                ),
              ),
              const Spacer(),
              BlocBuilder<ChordChartBloc, ChordChartState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    editing: (songId, rawText, parsedChart, steps, nashville, viewMode, key) {
                      return Row(
                        children: [
                          FilterChip(
                            label: const Text('Nashville'),
                            selected: nashville,
                            onSelected: (_) => context.read<ChordChartBloc>().add(const ChordChartEvent.toggleNashville()),
                          ),
                          const SizedBox(width: 8),
                          DropdownButton<String>(
                            value: viewMode,
                            items: const [
                              DropdownMenuItem(value: 'full', child: Text('Full')),
                              DropdownMenuItem(value: 'lyrics', child: Text('Lyrics Only')),
                              DropdownMenuItem(value: 'chords', child: Text('Chords Only')),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                context.read<ChordChartBloc>().add(ChordChartEvent.changeViewMode(val));
                              }
                            },
                          ),
                        ],
                      );
                    },
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),
            ],
          ),
        ),

        Expanded(
          child: widget.readOnly
              ? _buildPreview(context)
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Raw Text Editor
                    Expanded(flex: 1, child: _buildEditor(context)),

                    // Vertical Divider
                    const VerticalDivider(width: 1),

                    // Live Preview
                    Expanded(flex: 1, child: _buildPreview(context)),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildEditor(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Theme.of(context).colorScheme.surface,
      child: TextField(
        controller: _controller,
        maxLines: null,
        expands: true,
        style: const TextStyle(fontFamily: 'monospace'),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Enter ChordMark here...\n\n# Verse 1\nC     G\nLyrics',
        ),
        onChanged: (val) {
          context.read<ChordChartBloc>().add(ChordChartEvent.textChanged(val));
        },
      ),
    );
  }

  Widget _buildPreview(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Theme.of(context).colorScheme.surface,
      child: SingleChildScrollView(
        child: BlocBuilder<ChordChartBloc, ChordChartState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              editing: (songId, rawText, chart, steps, nashville, viewMode, key) {
                return CustomPaint(
                  size: const Size(
                    double.infinity,
                    2000,
                  ), // Height is an approximation for scrolling
                  painter: ChordAlignmentRenderer(
                    chart: chart,
                    textColor:
                        Theme.of(context).textTheme.bodyMedium?.color ??
                        Colors.black,
                    useNashvilleNumbers: nashville,
                    songKey: key,
                    viewMode: viewMode,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
