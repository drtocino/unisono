import 'dart:convert';
import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/import/domain/entities/parsed_song.dart';
import 'package:unisono/features/import/data/parsers/propresenter_parser.dart';
import 'package:unisono/features/import/data/parsers/openlyric_parser.dart';

@lazySingleton
class FileImportService {
  final ProPresenterParser proPresenterParser;
  final OpenLyricParser openLyricParser;

  FileImportService({
    required this.proPresenterParser,
    required this.openLyricParser,
  });

  Future<Either<String, ParsedSong>> importFile(File file) async {
    try {
      final extension = file.path.split('.').last.toLowerCase();

      if (extension == 'mxl') {
        final bytes = await file.readAsBytes();
        final base64String = base64Encode(bytes);
        return Right(
          ParsedSong(
            title: file.path.split(Platform.pathSeparator).last,
            formatType: 'sheet_music',
            content: 'mxl_base64:$base64String',
          ),
        );
      }

      final content = await file.readAsString();

      if (extension == 'pro' || extension == 'pro6' || extension == 'pro7') {
        return await proPresenterParser.parse(content);
      } else if (extension == 'xml') {
        // XML can be OpenLyric or MusicXML
        if (content.contains('<score-partwise') || content.contains('<mei')) {
          // It's MusicXML or MEI
          final titleMatch =
              RegExp(r'<work-title>(.*?)</work-title>').firstMatch(content) ??
              RegExp(
                r'<movement-title>(.*?)</movement-title>',
              ).firstMatch(content);
          return Right(
            ParsedSong(
              title:
                  titleMatch?.group(1) ??
                  file.path.split(Platform.pathSeparator).last,
              formatType: 'sheet_music',
              content: content,
            ),
          );
        }
        // Otherwise assume OpenLyric
        return await openLyricParser.parse(content);
      } else if (extension == 'musicxml' || extension == 'mei') {
        final titleMatch =
            RegExp(r'<work-title>(.*?)</work-title>').firstMatch(content) ??
            RegExp(
              r'<movement-title>(.*?)</movement-title>',
            ).firstMatch(content);
        return Right(
          ParsedSong(
            title:
                titleMatch?.group(1) ??
                file.path.split(Platform.pathSeparator).last,
            formatType: 'sheet_music',
            content: content,
          ),
        );
      } else {
        return const Left('Unsupported file format');
      }
    } catch (e) {
      return Left('Failed to read file: ${e.toString()}');
    }
  }
}
