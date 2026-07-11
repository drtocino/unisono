import 'package:flutter/material.dart';
import '../../domain/entities/annotation.dart';

class AnnotationOverlay extends StatelessWidget {
  final List<Annotation> annotations;

  const AnnotationOverlay({super.key, required this.annotations});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _AnnotationPainter(annotations),
      size: Size.infinite,
    );
  }
}

class _AnnotationPainter extends CustomPainter {
  final List<Annotation> annotations;

  _AnnotationPainter(this.annotations);

  @override
  void paint(Canvas canvas, Size size) {
    for (final annotation in annotations) {
      annotation.map(
        text: (textAnn) {
          final textPainter = TextPainter(
            text: TextSpan(
              text: textAnn.text,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
            textDirection: TextDirection.ltr,
          );
          textPainter.layout();
          textPainter.paint(canvas, textAnn.position);
        },
        stroke: (strokeAnn) {
          final paint = Paint()
            ..color = strokeAnn.color
            ..strokeWidth = strokeAnn.strokeWidth
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round;

          if (strokeAnn.points.isEmpty) return;

          final path = Path();
          path.moveTo(strokeAnn.points.first.dx, strokeAnn.points.first.dy);
          for (int i = 1; i < strokeAnn.points.length; i++) {
            path.lineTo(strokeAnn.points[i].dx, strokeAnn.points[i].dy);
          }
          canvas.drawPath(path, paint);
        },
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AnnotationPainter oldDelegate) {
    return oldDelegate.annotations != annotations;
  }
}
