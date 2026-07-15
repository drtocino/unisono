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
      final content = await file.readAsString();
      final extension = file.path.split('.').last.toLowerCase();
      
      if (extension == 'pro' || extension == 'pro6' || extension == 'pro7') {
        return await proPresenterParser.parse(content);
      } else if (extension == 'xml') {
        // Simple heuristic for OpenLyric
        return await openLyricParser.parse(content);
      } else {
        return const Left('Unsupported file format');
      }
    } catch (e) {
      return Left('Failed to read file: \${e.toString()}');
    }
  }
}
