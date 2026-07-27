import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:xml/xml.dart';
import 'package:unisono/features/import/domain/entities/parsed_song.dart';
import 'package:unisono/features/import/domain/repositories/song_parser.dart';

@injectable
class ProPresenterParser implements SongParser {
  @override
  Future<Either<String, ParsedSong>> parse(String content) async {
    try {
      final document = XmlDocument.parse(content);
      
      final root = document.rootElement;
      if (root.name.local != 'RVPresentation') {
        return const Left('Invalid ProPresenter file');
      }

      final title = root.getAttribute('title') ?? 'Unknown Title';
      
      // Extract lyrics from RVTextElement nodes
      final textElements = document.findAllElements('RVTextElement');
      final StringBuffer lyricsBuffer = StringBuffer();
      
      for (final element in textElements) {
        final text = element.getAttribute('text');
        if (text != null && text.isNotEmpty) {
          // Decode simple RTF or HTML tags if present (simplified here)
          // ProPresenter stores text usually as plain text with line breaks
          // or base64 encoded RTF depending on the version. 
          // For this example, we assume plain text is in the 'text' attribute.
          lyricsBuffer.writeln(text);
        }
      }

      final lyricsText = lyricsBuffer.toString().trim();

      return Right(ParsedSong(
        title: title,
        artist: null, // Extract artist if available in ProPresenter format
        formatType: 'lyrics',
        content: lyricsText,
      ));
    } catch (e) {
      return Left('Failed to parse ProPresenter file: ${e.toString()}');
    }
  }
}
