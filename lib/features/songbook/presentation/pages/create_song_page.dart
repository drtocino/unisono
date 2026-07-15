import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:unisono/features/songbook/presentation/bloc/songbook_bloc.dart';

class CreateSongPage extends StatefulWidget {
  const CreateSongPage({super.key});

  @override
  State<CreateSongPage> createState() => _CreateSongPageState();
}

class _CreateSongPageState extends State<CreateSongPage> {
  final _titleController = TextEditingController();
  final _artistController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _selectedFormat = 'chord_chart';

  @override
  void dispose() {
    _titleController.dispose();
    _artistController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<SongbookBloc>().add(
        SongbookEvent.createSong(
          _titleController.text.trim(),
          _artistController.text.trim().isEmpty ? null : _artistController.text.trim(),
          _selectedFormat,
          null, // No initial content
        ),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Song')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => value == null || value.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _artistController,
                decoration: const InputDecoration(labelText: 'Artist (Optional)'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedFormat,
                decoration: const InputDecoration(labelText: 'Format'),
                items: const [
                  DropdownMenuItem(value: 'chord_chart', child: Text('Chord Chart')),
                  DropdownMenuItem(value: 'lyrics', child: Text('Lyric Sheet')),
                  DropdownMenuItem(value: 'sheet_music', child: Text('Sheet Music')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedFormat = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Create'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
