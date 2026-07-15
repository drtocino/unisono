import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/import/data/parsers/propresenter_parser.dart';
import 'package:unisono/features/import/data/parsers/openlyric_parser.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';

void main() {
  group('Import Mappers', () {
    test('ProPresenterParser extracts title and lyrics', () async {
      final parser = ProPresenterParser();
      final xmlContent = '''
      <RVPresentation documentType="Song" title="Test Song">
        <RVTextElement text="Verse 1\nHello world" />
      </RVPresentation>
      ''';
      
      final result = await parser.parse(xmlContent);
      
      expect(result.isRight(), isTrue);
      result.fold(
        (l) => fail('Should be right'),
        (r) {
          expect(r.title, 'Test Song');
          expect(r.lyrics, contains('Hello world'));
        },
      );
    });

    test('OpenLyricParser extracts title and lyrics', () async {
      final parser = OpenLyricParser();
      final xmlContent = '''
      <song>
        <properties>
          <titles>
            <title>OpenLyric Song</title>
          </titles>
        </properties>
        <lyrics>
          <verse name="v1">
            <lines>Line 1\nLine 2</lines>
          </verse>
        </lyrics>
      </song>
      ''';
      
      final result = await parser.parse(xmlContent);
      
      expect(result.isRight(), isTrue);
      result.fold(
        (l) => fail('Should be right'),
        (r) {
          expect(r.title, 'OpenLyric Song');
          expect(r.lyrics, contains('Line 1\nLine 2'));
        },
      );
    });
  });
}
