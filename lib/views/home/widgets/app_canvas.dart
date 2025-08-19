import 'package:flutter/material.dart';
import 'package:basic_canvas_app/core/models/stroke.dart';
import 'package:basic_canvas_app/core/providers/drawing_provider.dart';
import 'package:provider/provider.dart';
import 'canvas_painter.dart';

/// This is the main canvas that drawing is done on; it contains the strokes and the clear button.
class AppCanvas extends StatefulWidget {
  const AppCanvas({super.key});

  @override
  State<AppCanvas> createState() => _AppCanvasState();
}

class _AppCanvasState extends State<AppCanvas> {
  Size? _lastKnownCanvasSize;

  @override
  Widget build(BuildContext context) {
    final DrawingProvider drawingProvider = context.read<DrawingProvider>();

    return Column(
      children: [
        // Clear Button
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: drawingProvider.clearCanvas,
              tooltip: 'Clear Canvas',
              icon: const Icon(Icons.clear),
            ),
          ],
        ),
        // Canvas
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: Card(
              elevation: 10,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: const BorderSide(color: Colors.grey),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final Size newSize = Size(constraints.maxWidth, constraints.maxHeight);

                    if (_lastKnownCanvasSize != newSize) {
                      _lastKnownCanvasSize = newSize;
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        drawingProvider.setCanvasSize(newSize);
                      });
                    }

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onPanStart: (DragStartDetails details) => drawingProvider.startStroke(details.localPosition),
                      onPanUpdate: (DragUpdateDetails details) => drawingProvider.addPoint(details.localPosition),
                      onPanEnd: (DragEndDetails details) => drawingProvider.endStroke(),
                      child: Selector<DrawingProvider, ({List<Stroke> strokes, Size canvasSize})>(
                        selector: (BuildContext context, DrawingProvider providerData) => (
                          strokes: providerData.strokes,
                          canvasSize: providerData.canvasSize,
                        ),
                        builder: (BuildContext context, ({List<Stroke> strokes, Size canvasSize}) providerData, Widget? child) => CustomPaint(
                          painter: CanvasPainter(strokes: providerData.strokes, canvasSize: providerData.canvasSize),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
