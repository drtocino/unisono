import 'package:injectable/injectable.dart';
import 'package:verovio_flutter/verovio_flutter.dart';
import '../../domain/entities/annotation.dart';
import '../../domain/repositories/sheet_music_ports.dart';

@Injectable(as: SheetMusicRenderPort)
class VerovioRenderAdapter implements SheetMusicRenderPort {
  final VerovioAsyncService _verovio;

  VerovioRenderAdapter(this._verovio);

  @override
  Future<RenderedPage?> renderSheet(String data, {int page = 1}) async {
    try {
      await _verovio.loadData(data);
      final totalPages = await _verovio.pageCount;
      final svgContent = await _verovio.renderToSvg(page);

      return RenderedPage(
        svgContent: svgContent,
        totalPages: totalPages,
      );
    } catch (e) {
      return null;
    }
  }
}
