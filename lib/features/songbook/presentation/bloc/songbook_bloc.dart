import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/domain/usecases/create_song.dart';
import 'package:unisono/features/songbook/domain/usecases/search_songs.dart';
import 'package:injectable/injectable.dart';

import 'package:unisono/features/songbook/domain/usecases/get_collections.dart';
import 'package:unisono/features/songbook/domain/usecases/create_collection.dart';
import 'package:unisono/features/songbook/domain/entities/personal_collection.dart';

part 'songbook_event.dart';
part 'songbook_state.dart';
part 'songbook_bloc.freezed.dart';

@injectable
class SongbookBloc extends Bloc<SongbookEvent, SongbookState> {
  final CreateSong createSong;
  final SearchSongs searchSongs;
  final GetCollections getCollections;
  final CreateCollection createCollection;

  SongbookBloc({
    required this.createSong,
    required this.searchSongs,
    required this.getCollections,
    required this.createCollection,
  }) : super(const SongbookState.initial()) {
    on<_SearchSongs>(_onSearchSongs);
    on<_CreateSong>(_onCreateSong);
    on<_CreateCollection>(_onCreateCollection);
    on<_SelectCollection>(_onSelectCollection);
  }

  Future<void> _onSearchSongs(_SearchSongs event, Emitter<SongbookState> emit) async {
    emit(const SongbookState.loading());
    await _loadData(emit, query: event.query);
  }

  Future<void> _onCreateSong(_CreateSong event, Emitter<SongbookState> emit) async {
    emit(const SongbookState.loading());
    final result = await createSong(
      title: event.title,
      artist: event.artist,
      ownerId: 'current_user',
      formatType: event.formatType,
      content: event.content,
    );
    
    await result.fold(
      (failure) async => emit(SongbookState.error(failure)),
      (_) async {
        await _loadData(emit);
      },
    );
  }

  Future<void> _onCreateCollection(_CreateCollection event, Emitter<SongbookState> emit) async {
    emit(const SongbookState.loading());
    final result = await createCollection(
      name: event.name,
      ownerId: 'current_user',
    );
    
    await result.fold(
      (failure) async => emit(SongbookState.error(failure)),
      (_) async {
        await _loadData(emit);
      },
    );
  }

  Future<void> _onSelectCollection(_SelectCollection event, Emitter<SongbookState> emit) async {
    final currentState = state;
    if (currentState is _Loaded) {
      emit(currentState.copyWith(selectedCollectionId: event.collectionId));
    }
  }

  Future<void> _loadData(Emitter<SongbookState> emit, {String query = ''}) async {
    final searchResult = await searchSongs(query);
    final collectionsResult = await getCollections('current_user');

    searchResult.fold(
      (failure) => emit(SongbookState.error(failure)),
      (songs) {
        collectionsResult.fold(
          (failure) => emit(SongbookState.error(failure)),
          (collections) {
            final currentState = state;
            String? selectedId;
            if (currentState is _Loaded) {
              selectedId = currentState.selectedCollectionId;
            }
            emit(SongbookState.loaded(
              songs: songs,
              collections: collections,
              selectedCollectionId: selectedId,
            ));
          },
        );
      },
    );
  }
}
