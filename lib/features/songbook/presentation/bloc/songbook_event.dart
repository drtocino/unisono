part of 'songbook_bloc.dart';

@freezed
class SongbookEvent with _$SongbookEvent {
  const factory SongbookEvent.searchSongs(String query) = _SearchSongs;
  const factory SongbookEvent.createSong(String title, String? artist) = _CreateSong;
}
