import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chord_chart_bloc.dart';
import 'chord_painter.dart';

class ChordEditor extends StatefulWidget {
  final String songId;
  final String initialText;

  const ChordEditor({
    super.key,
    required this.songId,
    required this.initialText,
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
      ChordChartEvent.loadChart(widget.songId, widget.initialText),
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
                    editing: (songId, rawText, parsedChart, steps) => Text(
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
            ],
          ),
        ),

        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Raw Text Editor
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Theme.of(context).colorScheme.surface,
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    expands: true,
                    style: const TextStyle(fontFamily: 'monospace'),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText:
                          'Enter ChordMark here...\n\n# Verse 1\nC     G\nLyrics',
                    ),
                    onChanged: (val) {
                      context.read<ChordChartBloc>().add(
                        ChordChartEvent.textChanged(val),
                      );
                    },
                  ),
                ),
              ),

              // Vertical Divider
              const VerticalDivider(width: 1),

              // Live Preview
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Theme.of(context).colorScheme.background,
                  child: SingleChildScrollView(
                    child: BlocBuilder<ChordChartBloc, ChordChartState>(
                      builder: (context, state) {
                        return state.when(
                          initial: () =>
                              const Center(child: CircularProgressIndicator()),
                          editing: (songId, rawText, chart, steps) {
                            return CustomPaint(
                              size: const Size(
                                double.infinity,
                                2000,
                              ), // Height is an approximation for scrolling
                              painter: ChordPainter(
                                chart: chart,
                                textColor:
                                    Theme.of(
                                      context,
                                    ).textTheme.bodyMedium?.color ??
                                    Colors.black,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
