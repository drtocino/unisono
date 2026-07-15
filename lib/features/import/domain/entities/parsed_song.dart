class ParsedSong {
  final String title;
  final String lyrics;
  final String? artist;

  ParsedSong({
    required this.title,
    required this.lyrics,
    this.artist,
  });
}
