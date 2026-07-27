import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:verovio_flutter/verovio_flutter.dart';
import 'package:flutter/widgets.dart';

void main() {
  testWidgets('dump svg', (tester) async {
    WidgetsFlutterBinding.ensureInitialized();
    final r = await VerovioResourceManager.ensureVerovioAssetsReady();
    final v = await VerovioAsyncService.spawn(resourcePath: r);
    await v.setOptionsJson('{}');
    await v.loadData('<mei xmlns="http://www.music-encoding.org/ns/mei"><music><body><mdiv><score><section><measure><staff n="1"><layer n="1"><note pname="c" oct="4" dur="4"/></layer></staff></measure></section></score></mdiv></body></music></mei>');
    final svg = await v.renderToSvg(1);
    File('verovio_output.svg').writeAsStringSync(svg);
  });
}
