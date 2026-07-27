import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:unisono/features/playlists/presentation/bloc/playlists_bloc.dart';
import 'package:unisono/features/playlists/presentation/bloc/playlists_event.dart';
import 'package:unisono/features/playlists/presentation/bloc/playlists_state.dart';

class PlaylistDetailPage extends StatefulWidget {
  final String playlistId;
  final PlaylistsBloc? bloc;

  const PlaylistDetailPage({super.key, required this.playlistId, this.bloc});

  @override
  State<PlaylistDetailPage> createState() => _PlaylistDetailPageState();
}

class _PlaylistDetailPageState extends State<PlaylistDetailPage> {
  late PlaylistsBloc _playlistsBloc;

  @override
  void _showAddSongDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Song'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Song ID (Mock)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                _playlistsBloc.add(
                  AddSongToPlaylistEvent(controller.text.trim()),
                );
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _playlistsBloc = widget.bloc ?? GetIt.I<PlaylistsBloc>();
    _playlistsBloc.add(SelectPlaylistEvent(widget.playlistId));
  }

  @override
  void dispose() {
    if (widget.bloc == null) {
      _playlistsBloc.close(); // Only close if we created/injected it here
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _playlistsBloc,
      child: Scaffold(
        appBar: AppBar(
          title: BlocBuilder<PlaylistsBloc, PlaylistsState>(
            builder: (context, state) =>
                Text(state.selectedPlaylist?.name ?? 'Loading...'),
          ),
          actions: [
            BlocBuilder<PlaylistsBloc, PlaylistsState>(
              builder: (context, state) {
                final isLocked = state.selectedPlaylist?.isLocked ?? false;
                return IconButton(
                  icon: Icon(isLocked ? Icons.lock : Icons.lock_open),
                  tooltip: isLocked ? 'Unlock Playlist' : 'Lock Playlist',
                  onPressed: () => _playlistsBloc.add(const ToggleLockEvent()),
                );
              },
            ),
          ],
        ),
        floatingActionButton: BlocBuilder<PlaylistsBloc, PlaylistsState>(
          builder: (context, state) {
            final isLocked = state.selectedPlaylist?.isLocked ?? false;
            if (isLocked) return const SizedBox.shrink();

            return FloatingActionButton(
              onPressed: () => _showAddSongDialog(context),
              child: const Icon(Icons.add),
            );
          },
        ),
        body: BlocConsumer<PlaylistsBloc, PlaylistsState>(
          listener: (context, state) {
            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error!),
                  backgroundColor: Colors.red,
                ),
              );
            }
            if (state.successMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.successMessage!),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.isLoading && state.selectedPlaylist == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.selectedPlaylist == null) {
              return const Center(child: Text('Playlist not found'));
            }

            final items = state.selectedPlaylistItems;
            final isLocked = state.selectedPlaylist!.isLocked;

            if (items.isEmpty) {
              return const Center(child: Text('No songs in this playlist.'));
            }

            return ReorderableListView.builder(
              itemCount: items.length,
              onReorder: (oldIndex, newIndex) {
                if (!isLocked) {
                  _playlistsBloc.add(ReorderPlaylistEvent(oldIndex, newIndex));
                }
              },
              itemBuilder: (context, index) {
                final item = items[index];
                final song = state.songsCache[item.songId];

                return ListTile(
                  key: ValueKey(item.id),
                  title: Text(song?.title ?? 'Unknown Song (${item.songId})'),
                  subtitle: Text(song?.artist ?? 'Unknown Artist'),
                  trailing: isLocked ? null : const Icon(Icons.drag_handle),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
