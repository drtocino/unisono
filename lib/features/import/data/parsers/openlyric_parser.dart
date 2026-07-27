import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:xml/xml.dart';
import 'package:unisono/features/import/domain/entities/parsed_song.dart';
import 'package:unisono/features/import/domain/repositories/song_parser.dart';

@injectable
class OpenLyricParser implements SongParser {
  @override
  Future<Either<String, ParsedSong>> parse(String content) async {
    try {
      final document = XmlDocument.parse(content);
      
      final root = document.rootElement;
      if (root.name.local != 'song') {
        return const Left('Invalid OpenLyric file');
      }

      // Extract title
      final titles = document.findAllElements('title');
      final title = titles.isNotEmpty ? titles.first.innerText : 'Unknown Title';
      
      // Extract lyrics
      final verses = document.findAllElements('verse');
      final StringBuffer lyricsBuffer = StringBuffer();
      
      for (final verse in verses) {
        final name = verse.getAttribute('name');
        if (name != null) {
          lyricsBuffer.writeln('[\$name]');
        }
        
        final lines = verse.findAllElements('lines');
        for (final line in lines) {
          // OpenLyric stores line breaks usually with <br/> or raw text
          // For simplicity, we just take the inner text which handles basic XML
          final text = line.innerText;
          lyricsBuffer.writeln(text);
        }
        lyricsBuffer.writeln(); // Blank line between verses
      }
      
      final lyricsText = lyricsBuffer.toString().trim();

      return Right(ParsedSong(
        title: title,
        artist: null,
        formatType: 'lyrics',
        content: lyricsText,
      ));
    } catch (e) {
      return Left('Failed to parse OpenLyric file: ${e.toString()}');
    }
  }
}
