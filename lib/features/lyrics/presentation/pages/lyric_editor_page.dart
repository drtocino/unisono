import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../bloc/lyric_bloc.dart';
import '../widgets/lyric_editor_field.dart';
import '../widgets/lyric_section_navigator.dart';

class LyricEditorPage extends StatelessWidget {
  final String songId;
  final String initialContent;

  const LyricEditorPage({
    super.key,
    required this.songId,
    required this.initialContent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<LyricBloc>()
        ..add(LyricEvent.loadSheet(songId: songId, rawText: initialContent)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Lyrics'),
          actions: [
            BlocBuilder<LyricBloc, LyricState>(
              builder: (context, state) {
                return state.maybeWhen(
                  editing: (_, _, _, isSaving) {
                    if (isSaving) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Center(
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      );
                    }
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Center(
                        child: Icon(Icons.cloud_done, color: Colors.green),
                      ),
                    );
                  },
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            const LyricSectionNavigator(),
            Expanded(child: LyricEditorField(initialText: initialContent)),
          ],
        ),
      ),
    );
  }
}
