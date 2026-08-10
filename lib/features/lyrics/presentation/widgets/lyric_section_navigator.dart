import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/lyric_bloc.dart';

class LyricSectionNavigator extends StatelessWidget {
  const LyricSectionNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LyricBloc, LyricState>(
      builder: (context, state) {
        return state.maybeWhen(
          editing: (_, _, sheet, _) {
            if (sheet.sections.isEmpty) {
              return const SizedBox.shrink();
            }

            return Container(
              height: 50,
              color: Theme.of(context).colorScheme.surfaceVariant,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: sheet.sections.length,
                itemBuilder: (context, index) {
                  final section = sheet.sections[index];
                  final title = section.title ?? 'Section ${index + 1}';
                  final rep = section.repetitions > 1
                      ? ' (x${section.repetitions})'
                      : '';

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4.0,
                      vertical: 8.0,
                    ),
                    child: ActionChip(
                      label: Text('$title$rep'),
                      onPressed: () {
                        // In a real app, this would scroll the TextField to the section.
                        // We would need a ScrollController passed down or a more complex sync mechanism.
                        // For this phase, it serves as an outline indicator.
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Jump to $title - coming soon!'),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
