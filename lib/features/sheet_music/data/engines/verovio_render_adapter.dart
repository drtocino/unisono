import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:verovio_flutter/verovio_flutter.dart';
import '../../domain/entities/annotation.dart';
import '../../domain/repositories/sheet_music_ports.dart';

@Injectable(as: SheetMusicRenderPort)
class VerovioRenderAdapter implements SheetMusicRenderPort {
  final VerovioAsyncService _verovio;

  VerovioRenderAdapter(this._verovio);

  @override
  Future<RenderedDocument?> renderSheet(String data) async {
    try {
      // Configure Verovio for WebView rendering
      // We don't remove svgCss or svgRemoveXlink here since the WebView can process everything properly.
      await _verovio.setOptionsJson(jsonEncode({
        'pageHeight': 2970,
        'pageWidth': 2100,
        'scale': 40,
      }));

      // Load data
      if (data.startsWith('mxl_base64:')) {
        debugPrint('[VerovioAdapter] loading MXL base64 data (${data.length} chars)');
        await _verovio.loadZipDataBase64(data.substring(11));
      } else {
        debugPrint('[VerovioAdapter] loading text data (${data.length} chars)');
        await _verovio.loadData(data);
      }

      final totalPages = await _verovio.pageCount;
      debugPrint('[VerovioAdapter] pageCount = $totalPages');

      if (totalPages == 0) {
        debugPrint('[VerovioAdapter] ERROR: pageCount is 0');
        return null;
      }

      List<String> pages = [];
      for (int p = 1; p <= totalPages; p++) {
        final svgContent = await _verovio.renderToSvg(p);
        if (svgContent.isEmpty) {
          debugPrint('[VerovioAdapter] ERROR: SVG is empty for page $p');
          return null;
        }
        pages.add(svgContent);
      }

      return RenderedDocument(
        pages: pages,
      );
    } catch (e, stack) {
      debugPrint('[VerovioAdapter] EXCEPTION: $e');
      debugPrint('[VerovioAdapter] Stack: $stack');
      return null;
    }
  }
}
