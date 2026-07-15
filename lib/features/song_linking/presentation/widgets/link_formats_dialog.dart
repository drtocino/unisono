import 'package:flutter/material.dart';

class LinkFormatsDialog extends StatefulWidget {
  final String currentSongId;
  final Function(String linkedSongId) onLink;

  const LinkFormatsDialog({
    super.key,
    required this.currentSongId,
    required this.onLink,
  });

  @override
  State<LinkFormatsDialog> createState() => _LinkFormatsDialogState();
}

class _LinkFormatsDialogState extends State<LinkFormatsDialog> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Link Another Format'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Search for another song to link this one with.'),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              labelText: 'Search by title',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          // Placeholder for search results list
          const Expanded(
            child: Center(child: Text('Search results will appear here.')),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            // Placeholder for selected song ID
            widget.onLink('selected-song-id');
            Navigator.of(context).pop();
          },
          child: const Text('Link'),
        ),
      ],
    );
  }
}
