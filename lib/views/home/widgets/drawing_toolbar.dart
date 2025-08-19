import 'package:flutter/material.dart';
import 'package:basic_canvas_app/core/providers/drawing_provider.dart';
import 'package:basic_canvas_app/core/utilities/colors.dart';
import 'package:provider/provider.dart';
import 'color_picker.dart';

/// This is the toolbar that contains the brush size, brush size slider, brush colour, and colour picker; it is used to control the brush size and colour.
class DrawingToolbar extends StatefulWidget {
  final bool isTabletLayout;

  const DrawingToolbar({super.key, this.isTabletLayout = false});

  @override
  State<DrawingToolbar> createState() => _DrawingToolbarState();
}

class _DrawingToolbarState extends State<DrawingToolbar> {
  /// Shows a picker for selecting more colours.
  void _showColorPicker() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final double screenWidth = MediaQuery.of(context).size.width;
        final bool isTablet = screenWidth >= 768;

        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Choose Colour',
            style: TextStyle(
              fontSize: isTablet ? 22 : 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          content: ColorPicker(isTabletLayout: isTablet),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Done',
                style: TextStyle(
                  fontSize: isTablet ? 18 : 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final DrawingProvider drawingProvider = context.read<DrawingProvider>();
    final double spacing = widget.isTabletLayout ? 12 : 8;

    return Selector<DrawingProvider, ({double brushSize, Color brushColor})>(
      selector: (BuildContext context, DrawingProvider brush) => (brushSize: brush.brushSize, brushColor: brush.brushColor),
      builder: (BuildContext context, ({double brushSize, Color brushColor}) brush, Widget? child) {
        return SingleChildScrollView(
          child: Column(
            spacing: spacing,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Brush Size Card
              Card(
                margin: EdgeInsets.zero,
                elevation: 10,
                color: Colors.white,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(widget.isTabletLayout ? 12.0 : 8.0),
                  child: Column(
                    spacing: widget.isTabletLayout ? 8 : 2,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Brush Size Title and Value
                      Text(
                        'Brush size: ${brush.brushSize.round()}px',
                        style: TextStyle(fontSize: widget.isTabletLayout ? 18 : 16, fontWeight: FontWeight.w500),
                      ),
                      // Brush Size Slider
                      Slider.adaptive(
                        value: brush.brushSize,
                        min: 1.0,
                        max: 50.0,
                        divisions: 49,
                        activeColor: brush.brushColor,
                        label: brush.brushSize.round().toString(),
                        onChanged: drawingProvider.setBrushSize,
                      ),
                    ],
                  ),
                ),
              ),
              // Brush Colour Card
              Card(
                margin: EdgeInsets.zero,
                elevation: 10,
                color: Colors.white,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(widget.isTabletLayout ? 16.0 : 12.0),
                  child: Column(
                    spacing: widget.isTabletLayout ? 12 : 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Brush Colour Title
                      Text(
                        'Brush Colour',
                        style: TextStyle(fontSize: widget.isTabletLayout ? 18 : 16, fontWeight: FontWeight.w500),
                      ),
                      // Wrapped List of Colours
                      Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: ListOfColors.basicColors
                            .map(
                              (Color color) => GestureDetector(
                                onTap: () => drawingProvider.setBrushColor(color),
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: brush.brushColor == color ? Colors.white : Colors.grey,
                                      width: brush.brushColor == color ? 3 : 1,
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      // More Colours Picker
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: _showColorPicker,
                          icon: Icon(Icons.palette, size: widget.isTabletLayout ? 20 : 18),
                          label: Text('More Colours', style: TextStyle(fontSize: widget.isTabletLayout ? 16 : 14)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
