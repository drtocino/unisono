import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/lyric_bloc.dart';

class LyricEditorField extends StatefulWidget {
  final String initialText;

  const LyricEditorField({super.key, required this.initialText});

  @override
  State<LyricEditorField> createState() => _LyricEditorFieldState();
}

class _LyricEditorFieldState extends State<LyricEditorField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLines: null,
      expands: true,
      style: const TextStyle(
        fontSize: 18,
        height: 1.5,
      ),
      decoration: const InputDecoration(
        border: InputBorder.none,
        hintText: 'Enter your lyrics here...\n\n# Verse 1\nAmazing Grace',
        contentPadding: EdgeInsets.all(16.0),
      ),
      onChanged: (val) {
        context.read<LyricBloc>().add(LyricEvent.textChanged(val));
      },
    );
  }
}
