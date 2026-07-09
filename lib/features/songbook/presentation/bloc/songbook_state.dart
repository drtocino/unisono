part of 'songbook_bloc.dart';

@freezed
class SongbookState with _$SongbookState {
  const factory SongbookState.initial() = _Initial;
  const factory SongbookState.loading() = _Loading;
  const factory SongbookState.loaded(List<Song> songs) = _Loaded;
  const factory SongbookState.error(String message) = _Error;
}
