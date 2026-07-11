import 'package:flutter_test/flutter_test.dart';
import 'package:verovio_flutter/verovio_flutter.dart';
import 'package:unisono/features/sheet_music/data/engines/verovio_render_adapter.dart';

class MockVerovioAsyncService implements VerovioAsyncService {
  String? lastLoadedData;
  bool shouldFailLoad = false;
  String renderResult = '<svg>mock</svg>';
  int _pageCount = 1;

  @override
  Future<void> loadData(String data) async {
    lastLoadedData = data;
    if (shouldFailLoad) throw Exception('Load failed');
  }

  @override
  Future<int> get pageCount async => _pageCount;

  @override
  Future<String> renderToSvg(int pageNo, {bool xmlDeclaration = false}) async => renderResult;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('VerovioRenderAdapter', () {
    late VerovioRenderAdapter adapter;
    late MockVerovioAsyncService mockVerovio;

    setUp(() {
      mockVerovio = MockVerovioAsyncService();
      adapter = VerovioRenderAdapter(mockVerovio);
    });

    test('should render first page to SVG when loading valid data', () async {
      const musicXml = '<score-partwise></score-partwise>';
      const svgOutput = '<svg>mock</svg>';

      mockVerovio.shouldFailLoad = false;
      mockVerovio.renderResult = svgOutput;

      final result = await adapter.renderSheet(musicXml, page: 1);

      expect(result, isNotNull);
      expect(result!.svgContent, svgOutput);
      expect(result.totalPages, 1);
      expect(mockVerovio.lastLoadedData, musicXml);
    });

    test('should return null when loading invalid data', () async {
      const invalidData = 'invalid';

      mockVerovio.shouldFailLoad = true;

      final result = await adapter.renderSheet(invalidData, page: 1);

      expect(result, isNull);
      expect(mockVerovio.lastLoadedData, invalidData);
    });
  });
}
