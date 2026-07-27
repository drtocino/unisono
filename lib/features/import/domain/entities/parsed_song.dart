class ParsedSong {
  final String title;
  final String? artist;
  final String formatType;
  final String content;

  ParsedSong({
    required this.title,
    this.artist,
    required this.formatType,
    required this.content,
  });
}
