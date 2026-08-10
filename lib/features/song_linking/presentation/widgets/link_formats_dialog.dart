import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/domain/usecases/search_songs.dart';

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
  List<Song> _results = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  Future<void> _onSearchChanged() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      if (mounted) setState(() => _results = []);
      return;
    }
    
    setState(() => _isSearching = true);
    final searchUsecase = GetIt.I<SearchSongs>();
    final result = await searchUsecase(query);
    
    if (mounted) {
      setState(() {
        _isSearching = false;
        result.fold(
          (l) => _results = [],
          (r) => _results = r.where((s) => s.id != widget.currentSongId).toList(),
        );
      });
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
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
          // Search results list
          Expanded(
            child: _isSearching
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty
                    ? const Center(child: Text('No results found.'))
                    : ListView.builder(
                        itemCount: _results.length,
                        itemBuilder: (context, index) {
                          final song = _results[index];
                          return ListTile(
                            title: Text(song.title),
                            subtitle: song.artist != null ? Text(song.artist!) : null,
                            onTap: () {
                              widget.onLink(song.id);
                              Navigator.of(context).pop();
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
