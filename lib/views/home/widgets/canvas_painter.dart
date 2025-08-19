import 'package:flutter/material.dart';
import 'package:basic_canvas_app/core/models/stroke.dart';

/// This is the custom painter that draws the strokes on the canvas.
class CanvasPainter extends CustomPainter {
  CanvasPainter({required this.strokes, required this.canvasSize});

  final List<Stroke> strokes;
  final Size canvasSize;

  /// Converts a normalised coordinate back to local coordinates
  Offset _denormalisePoint(Offset normalisedPoint) {
    return Offset(normalisedPoint.dx * canvasSize.width, normalisedPoint.dy * canvasSize.height);
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final Stroke stroke in strokes) {
      if (stroke.points.isEmpty) continue;

      if (stroke.points.length == 1) {
        final Offset point = _denormalisePoint(stroke.points.first);
        canvas.drawCircle(point, stroke.paint.strokeWidth / 2, stroke.paint);
      } else {
        final Path path = Path();
        final Offset firstPoint = _denormalisePoint(stroke.points.first);
        path.moveTo(firstPoint.dx, firstPoint.dy);

        if (stroke.points.length == 2) {
          final Offset secondPoint = _denormalisePoint(stroke.points[1]);
          path.lineTo(secondPoint.dx, secondPoint.dy);
        } else {
          for (int i = 1; i < stroke.points.length - 1; i++) {
            final Offset currentPoint = _denormalisePoint(stroke.points[i]);
            final Offset nextPoint = _denormalisePoint(stroke.points[i + 1]);
            final Offset controlPoint = Offset(
              (currentPoint.dx + nextPoint.dx) / 2,
              (currentPoint.dy + nextPoint.dy) / 2,
            );

            path.quadraticBezierTo(
              currentPoint.dx,
              currentPoint.dy,
              controlPoint.dx,
              controlPoint.dy,
            );
          }

          final Offset lastPoint = _denormalisePoint(stroke.points.last);
          path.lineTo(lastPoint.dx, lastPoint.dy);
        }
        canvas.drawPath(path, stroke.paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CanvasPainter oldDelegate) => true;
}
