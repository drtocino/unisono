import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/domain/usecases/create_song.dart';
import 'package:unisono/features/songbook/domain/usecases/search_songs.dart';

import 'package:injectable/injectable.dart';

part 'songbook_event.dart';
part 'songbook_state.dart';
part 'songbook_bloc.freezed.dart';

@injectable
class SongbookBloc extends Bloc<SongbookEvent, SongbookState> {
  final CreateSong createSong;
  final SearchSongs searchSongs;

  SongbookBloc({
    required this.createSong,
    required this.searchSongs,
  }) : super(const SongbookState.initial()) {
    on<_SearchSongs>(_onSearchSongs);
    on<_CreateSong>(_onCreateSong);
  }

  Future<void> _onSearchSongs(_SearchSongs event, Emitter<SongbookState> emit) async {
    emit(const SongbookState.loading());
    final result = await searchSongs(event.query);
    result.fold(
      (failure) => emit(SongbookState.error(failure)),
      (songs) => emit(SongbookState.loaded(songs)),
    );
  }

  Future<void> _onCreateSong(_CreateSong event, Emitter<SongbookState> emit) async {
    emit(const SongbookState.loading());
    // Hardcoded ownerId for now, normally would come from AuthBloc or UseCase
    final result = await createSong(
      title: event.title,
      artist: event.artist,
      ownerId: 'current_user',
    );
    
    await result.fold(
      (failure) async => emit(SongbookState.error(failure)),
      (_) async {
        // Refresh the list after creation
        final searchResult = await searchSongs('');
        searchResult.fold(
          (failure) => emit(SongbookState.error(failure)),
          (songs) => emit(SongbookState.loaded(songs)),
        );
      },
    );
  }
}
