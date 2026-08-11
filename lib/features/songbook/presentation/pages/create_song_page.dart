import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:unisono/features/songbook/presentation/bloc/songbook_bloc.dart';
import 'package:unisono/features/songbook/presentation/widgets/format_selection_cards.dart';
import 'package:unisono/features/sheet_music/domain/mei_generator.dart';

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
  String _selectedKey = 'C';
  String _selectedClef = 'C';

  @override
  void dispose() {
    _titleController.dispose();
    _artistController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      String? initialContent;
      if (_selectedFormat == 'sheet_music') {
        // Use the generated MEI
        initialContent = MeiGenerator.generateEmptyCStaff();
      } else if (_selectedFormat == 'chord_chart') {
        initialContent = '# Verse 1\n$_selectedKey';
      }

      context.read<SongbookBloc>().add(
        SongbookEvent.createSong(
          _titleController.text.trim(),
          _artistController.text.trim().isEmpty ? null : _artistController.text.trim(),
          _selectedFormat,
          initialContent,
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
              const Text('Format', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              FormatSelectionCards(
                selectedFormat: _selectedFormat,
                onFormatSelected: (format) {
                  setState(() {
                    _selectedFormat = format;
                  });
                },
              ),
              const SizedBox(height: 16),
              // Dynamic Extra Options
              if (_selectedFormat == 'chord_chart') ...[
                DropdownButtonFormField<String>(
                  value: _selectedKey,
                  decoration: const InputDecoration(labelText: 'Initial Key'),
                  items: const [
                    DropdownMenuItem(value: 'C', child: Text('C')),
                    DropdownMenuItem(value: 'G', child: Text('G')),
                    DropdownMenuItem(value: 'D', child: Text('D')),
                    DropdownMenuItem(value: 'A', child: Text('A')),
                    DropdownMenuItem(value: 'E', child: Text('E')),
                  ],
                  onChanged: (val) => setState(() => _selectedKey = val ?? 'C'),
                ),
              ] else if (_selectedFormat == 'sheet_music') ...[
                DropdownButtonFormField<String>(
                  value: _selectedClef,
                  decoration: const InputDecoration(labelText: 'Staff Clef'),
                  items: const [
                    DropdownMenuItem(value: 'C', child: Text('C Clef (Alto/Tenor)')),
                    DropdownMenuItem(value: 'G', child: Text('G Clef (Treble)')),
                    DropdownMenuItem(value: 'F', child: Text('F Clef (Bass)')),
                  ],
                  onChanged: (val) => setState(() => _selectedClef = val ?? 'C'),
                ),
              ],
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text('Create Song'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
