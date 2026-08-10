import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import 'package:unisono/app/injection.dart';
import 'package:unisono/core/services/file_import_service.dart';
import 'package:unisono/features/sync/presentation/bloc/sync_status_bloc.dart';
import 'package:unisono/features/sync/presentation/widgets/sync_status_indicator.dart';
import '../bloc/songbook_bloc.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SongbookBloc>().add(const SongbookEvent.searchSongs(''));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _importSong(BuildContext context) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pro', 'pro6', 'pro7', 'xml', 'musicxml', 'mxl', 'mei'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final importService = getIt<FileImportService>();
      
      // Show loading indicator
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Importing file...')),
      );

      final parseResult = await importService.importFile(file);
      
      if (!context.mounted) return;
      
      parseResult.fold(
        (error) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Import Error: $error'), backgroundColor: Colors.red),
        ),
        (parsedSong) {
          context.read<SongbookBloc>().add(
            SongbookEvent.createSong(
              parsedSong.title,
              parsedSong.artist ?? 'Unknown',
              parsedSong.formatType,
              parsedSong.content,
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Successfully imported: ${parsedSong.title}')),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Sync',
            onPressed: () {
              context.read<SyncStatusBloc>().add(const SyncStatusEvent.syncStarted());
            },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Center(child: SyncStatusIndicator()),
          ),
          IconButton(
            icon: const Icon(Icons.file_upload),
            tooltip: 'Import Song',
            onPressed: () => _importSong(context),
          ),
          IconButton(
            icon: const Icon(Icons.create_new_folder),
            tooltip: 'New Collection',
            onPressed: () {
              showDialog(
                context: context,
                builder: (dialogContext) {
                  final controller = TextEditingController();
                  return AlertDialog(
                    title: const Text('New Collection'),
                    content: TextField(
                      controller: controller,
                      decoration: const InputDecoration(hintText: 'Collection Name'),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          if (controller.text.trim().isNotEmpty) {
                            context.read<SongbookBloc>().add(
                              SongbookEvent.createCollection(controller.text.trim())
                            );
                            Navigator.pop(dialogContext);
                          }
                        },
                        child: const Text('Create'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search songs...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
              onChanged: (value) {
                context.read<SongbookBloc>().add(SongbookEvent.searchSongs(value));
              },
            ),
          ),
        ),
      ),
      body: BlocBuilder<SongbookBloc, SongbookState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('Start searching...')),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (songs, collections, selectedCollectionId) {
              final filteredSongs = selectedCollectionId == null
                  ? songs
                  : songs.where((s) {
                      final collection = collections.firstWhere((c) => c.id == selectedCollectionId);
                      return collection.songIds.contains(s.id);
                    }).toList();
                    
              return Column(
                children: [
                  if (collections.isNotEmpty)
                    SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        itemCount: collections.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: FilterChip(
                                label: const Text('All Songs'),
                                selected: selectedCollectionId == null,
                                onSelected: (_) {
                                  context.read<SongbookBloc>().add(const SongbookEvent.selectCollection(null));
                                },
                              ),
                            );
                          }
                          final collection = collections[index - 1];
                          return Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: FilterChip(
                              label: Text(collection.name),
                              selected: selectedCollectionId == collection.id,
                              onSelected: (_) {
                                context.read<SongbookBloc>().add(SongbookEvent.selectCollection(collection.id));
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  if (filteredSongs.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Start Performance'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: () {
                          context.push('/performance', extra: filteredSongs);
                        },
                      ),
                    ),
                  Expanded(
                    child: filteredSongs.isEmpty
                        ? const Center(child: Text('No songs found.'))
                        : ListView.builder(
                            itemCount: filteredSongs.length,
                            itemBuilder: (context, index) {
                              final song = filteredSongs[index];
                              return ListTile(
                                title: Text(song.title),
                                subtitle: Text(song.artist ?? 'Unknown Artist'),
                                onTap: () {
                                  context.push('/song/${song.id}');
                                },
                                trailing: PopupMenuButton<String>(
                                  icon: const Icon(Icons.more_vert),
                                  onSelected: (value) {
                                    if (value == 'delete_song') {
                                      showDialog(
                                        context: context,
                                        builder: (dialogCtx) => AlertDialog(
                                          title: const Text('Delete Song'),
                                          content: const Text('Are you sure you want to delete this song?'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(dialogCtx),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                context.read<SongbookBloc>().add(SongbookEvent.deleteSong(song.id));
                                                Navigator.pop(dialogCtx);
                                              },
                                              child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                            ),
                                          ],
                                        ),
                                      );
                                    } else if (value == 'add_to_collection') {
                                      showModalBottomSheet(
                                        context: context,
                                        builder: (bottomSheetContext) {
                                          return ListView(
                                            shrinkWrap: true,
                                            children: [
                                              const Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Text(
                                                  'Add to Collection',
                                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                                ),
                                              ),
                                              ...collections.map((c) => ListTile(
                                                title: Text(c.name),
                                                onTap: () {
                                                  context.read<SongbookBloc>().add(
                                                    SongbookEvent.addSongToCollection(song.id, c.id)
                                                  );
                                                  Navigator.pop(bottomSheetContext);
                                                },
                                              )),
                                            ],
                                          );
                                        },
                                      );
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: 'add_to_collection',
                                      child: Text('Add to Collection'),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete_song',
                                      child: Text('Delete Song', style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              );
            },
            error: (message) => Center(child: Text('Error: $message')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/create');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
