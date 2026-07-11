import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';
import 'package:unisono/features/playlists/domain/usecases/add_song_to_playlist.dart';
import 'package:unisono/features/playlists/domain/usecases/create_playlist.dart';
import 'package:unisono/features/playlists/domain/usecases/lock_playlist.dart';
import 'package:unisono/features/playlists/domain/usecases/reorder_playlist.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';
import 'playlists_event.dart';
import 'playlists_state.dart';

@injectable
class PlaylistsBloc extends Bloc<PlaylistsEvent, PlaylistsState> {
  final PlaylistRepository repository;
  final SongRepository songRepository;
  final CreatePlaylist createPlaylistUseCase;
  final AddSongToPlaylist addSongToPlaylistUseCase;
  final ReorderPlaylist reorderPlaylistUseCase;
  final LockPlaylist lockPlaylistUseCase;

  PlaylistsBloc(
    this.repository,
    this.songRepository,
    this.createPlaylistUseCase,
    this.addSongToPlaylistUseCase,
    this.reorderPlaylistUseCase,
    this.lockPlaylistUseCase,
  ) : super(const PlaylistsState()) {
    on<LoadGroupPlaylists>(_onLoadGroupPlaylists);
    on<SelectPlaylistEvent>(_onSelectPlaylist);
    on<CreatePlaylistEvent>(_onCreatePlaylist);
    on<AddSongToPlaylistEvent>(_onAddSongToPlaylist);
    on<ReorderPlaylistEvent>(_onReorderPlaylist);
    on<ToggleLockEvent>(_onToggleLock);
  }

  Future<void> _onLoadGroupPlaylists(LoadGroupPlaylists event, Emitter<PlaylistsState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    final result = await repository.getGroupPlaylists(event.groupId);
    result.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) => emit(state.copyWith(isLoading: false, groupPlaylists: r)),
    );
  }

  Future<void> _onSelectPlaylist(SelectPlaylistEvent event, Emitter<PlaylistsState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    
    final pResult = await repository.getPlaylist(event.playlistId);
    if (pResult.isLeft()) {
      emit(state.copyWith(isLoading: false, error: pResult.getLeft().toNullable()));
      return;
    }
    final playlist = pResult.getRight().toNullable()!;

    final itemsResult = await repository.getPlaylistItems(playlist.id);
    if (itemsResult.isLeft()) {
      emit(state.copyWith(isLoading: false, error: itemsResult.getLeft().toNullable()));
      return;
    }
    
    final items = itemsResult.getRight().toNullable()!;
    
    // Load songs for items
    final newCache = Map.of(state.songsCache);
    for (final item in items) {
      if (!newCache.containsKey(item.songId)) {
        final songResult = await songRepository.getSongById(item.songId);
        songResult.fold(
          (l) => null,
          (song) => newCache[song.id] = song,
        );
      }
    }

    emit(state.copyWith(
      isLoading: false,
      selectedPlaylist: playlist,
      selectedPlaylistItems: items,
      songsCache: newCache,
    ));
  }

  Future<void> _onCreatePlaylist(CreatePlaylistEvent event, Emitter<PlaylistsState> emit) async {
    emit(state.copyWith(isLoading: true, error: null, successMessage: null));
    final result = await createPlaylistUseCase(event.groupId, event.name, serviceDate: event.serviceDate, serviceType: event.serviceType);
    result.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) {
        emit(state.copyWith(
          isLoading: false, 
          successMessage: 'Playlist created!',
          groupPlaylists: [...state.groupPlaylists, r],
        ));
        add(SelectPlaylistEvent(r.id));
      },
    );
  }

  Future<void> _onAddSongToPlaylist(AddSongToPlaylistEvent event, Emitter<PlaylistsState> emit) async {
    if (state.selectedPlaylist == null) return;
    if (state.selectedPlaylist!.isLocked) {
      emit(state.copyWith(error: 'Cannot add song to locked playlist'));
      return;
    }

    emit(state.copyWith(isLoading: true, error: null, successMessage: null));
    final result = await addSongToPlaylistUseCase(state.selectedPlaylist!.id, event.songId);
    
    await result.fold(
      (l) async { emit(state.copyWith(isLoading: false, error: l)); },
      (r) async {
        // reload to ensure consistent state and sort order
        add(SelectPlaylistEvent(state.selectedPlaylist!.id));
      },
    );
  }

  Future<void> _onReorderPlaylist(ReorderPlaylistEvent event, Emitter<PlaylistsState> emit) async {
    if (state.selectedPlaylist == null) return;
    if (state.selectedPlaylist!.isLocked) {
      emit(state.copyWith(error: 'Cannot reorder locked playlist'));
      return;
    }

    final items = List.of(state.selectedPlaylistItems);
    
    int oldIndex = event.oldIndex;
    int newIndex = event.newIndex;
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    
    final item = items.removeAt(oldIndex);
    items.insert(newIndex, item);

    // Optimistic UI update
    emit(state.copyWith(selectedPlaylistItems: items));

    final ids = items.map((i) => i.id).toList();
    final result = await reorderPlaylistUseCase(state.selectedPlaylist!.id, ids);
    
    result.fold(
      (l) {
        // revert on failure
        emit(state.copyWith(error: l));
        add(SelectPlaylistEvent(state.selectedPlaylist!.id));
      },
      (_) {},
    );
  }

  Future<void> _onToggleLock(ToggleLockEvent event, Emitter<PlaylistsState> emit) async {
    if (state.selectedPlaylist == null) return;
    final isCurrentlyLocked = state.selectedPlaylist!.isLocked;
    
    emit(state.copyWith(isLoading: true, error: null, successMessage: null));
    
    if (isCurrentlyLocked) {
      final result = await repository.unlockPlaylist(state.selectedPlaylist!.id);
      result.fold(
        (l) => emit(state.copyWith(isLoading: false, error: l)),
        (r) => emit(state.copyWith(isLoading: false, selectedPlaylist: r, successMessage: 'Playlist unlocked')),
      );
    } else {
      final result = await lockPlaylistUseCase(state.selectedPlaylist!.id);
      result.fold(
        (l) => emit(state.copyWith(isLoading: false, error: l)),
        (r) => emit(state.copyWith(isLoading: false, selectedPlaylist: r, successMessage: 'Playlist locked')),
      );
    }
  }
}
