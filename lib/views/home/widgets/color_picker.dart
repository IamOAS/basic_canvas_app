import 'package:flutter/material.dart';
import 'package:basic_canvas_app/core/providers/drawing_provider.dart';
import 'package:basic_canvas_app/core/utilities/colors.dart';
import 'package:provider/provider.dart';

/// This is the picker that enables the selection of a colour from a larger list of colours.
class ColorPicker extends StatelessWidget {
  final bool isTabletLayout;
  const ColorPicker({super.key, this.isTabletLayout = false});

  @override
  Widget build(BuildContext context) {
    final double colorCircleSize = isTabletLayout ? 50 : 40;

    return Selector<DrawingProvider, Color>(
      selector: (BuildContext context, DrawingProvider brush) => brush.brushColor,
      builder: (BuildContext context, Color brushColor, Widget? child) {
        return SingleChildScrollView(
          child: Wrap(
            spacing: 14,
            runSpacing: 12,
            children: ListOfColors.allColors
                .map(
                  (Color color) => GestureDetector(
                    onTap: () => context.read<DrawingProvider>().setBrushColor(color),
                    child: Container(
                      width: colorCircleSize,
                      height: colorCircleSize,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: brushColor == color ? Colors.white : Colors.transparent,
                          width: 3,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
