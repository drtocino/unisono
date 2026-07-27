import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SheetMusicCanvas extends StatefulWidget {
  final String svgString;
  final Widget? overlay;

  const SheetMusicCanvas({super.key, required this.svgString, this.overlay});

  @override
  State<SheetMusicCanvas> createState() => _SheetMusicCanvasState();
}

class _SheetMusicCanvasState extends State<SheetMusicCanvas> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..loadHtmlString(_buildHtml(widget.svgString));
  }

  @override
  void didUpdateWidget(SheetMusicCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.svgString != widget.svgString) {
      _controller.loadHtmlString(_buildHtml(widget.svgString));
    }
  }

  String _buildHtml(String svgContent) {
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=4.0, user-scalable=yes">
  <style>
    body { margin: 0; padding: 0; background: white; overflow: auto; }
    svg { display: block; max-width: 100%; height: auto; }
  </style>
</head>
<body>
  $svgContent
</body>
</html>
''';
  }

  @override
  Widget build(BuildContext context) {
    if (widget.svgString.isEmpty) {
      return const Center(
        child: Text(
          'SVG content is empty',
          style: TextStyle(color: Colors.red),
        ),
      );
    }

    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (widget.overlay != null) Positioned.fill(child: widget.overlay!),
      ],
    );
  }
}
