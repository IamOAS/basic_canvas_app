import 'package:flutter/material.dart';
import 'package:basic_canvas_app/core/providers/drawing_provider.dart';
import 'package:provider/provider.dart';

/// This is the preview of the brush; it shows the size and colour of the brush.
class BrushPreview extends StatelessWidget {
  const BrushPreview({super.key, this.isTabletLayout = false});

  final bool isTabletLayout;

  @override
  Widget build(BuildContext context) {
    final double containerSize = isTabletLayout ? 100 : 70;
    final double titleFontSize = isTabletLayout ? 20 : 18;
    final double spacing = isTabletLayout ? 12 : 8;

    return Column(
      spacing: spacing,
      children: [
        // Brush Preview Title
        Text(
          'Brush Preview',
          style: TextStyle(fontSize: titleFontSize, fontWeight: FontWeight.bold),
        ),
        // Brush Preview Container
        Card(
          elevation: 10,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Colors.grey),
          ),
          child: Container(
            width: containerSize,
            height: containerSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
            child: Center(
              child: Selector<DrawingProvider, ({double brushSize, Color brushColor})>(
                selector: (BuildContext context, DrawingProvider drawingProvider) => (
                  brushSize: drawingProvider.brushSize,
                  brushColor: drawingProvider.brushColor,
                ),
                builder: (BuildContext context, ({double brushSize, Color brushColor}) brush, Widget? child) {
                  return Container(
                    width: brush.brushSize,
                    height: brush.brushSize,
                    decoration: BoxDecoration(color: brush.brushColor, shape: BoxShape.circle),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
