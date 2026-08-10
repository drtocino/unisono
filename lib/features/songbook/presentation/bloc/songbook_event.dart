part of 'songbook_bloc.dart';

@freezed
class SongbookEvent with _$SongbookEvent {
  const factory SongbookEvent.searchSongs(String query) = _SearchSongs;
  const factory SongbookEvent.createSong(String title, String? artist, String formatType, String? content) = _CreateSong;
  const factory SongbookEvent.createCollection(String name) = _CreateCollection;
  const factory SongbookEvent.addSongToCollection(String songId, String collectionId) = _AddSongToCollection;
  const factory SongbookEvent.selectCollection(String? collectionId) = _SelectCollection;
  const factory SongbookEvent.deleteSong(String id) = _DeleteSong;
}
