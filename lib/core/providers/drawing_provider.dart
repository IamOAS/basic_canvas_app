import 'package:flutter/material.dart';
import 'package:basic_canvas_app/core/models/stroke.dart';

class DrawingProvider extends ChangeNotifier {
  /// The current canvas size
  Size _canvasSize = Size.zero;

  /// The size of the brush being used to draw on the canvas.
  double _brushSize = 5.0;

  /// The colour of the brush being used to draw on the canvas.
  Color _brushColor = Colors.pink;

  /// Whether the canvas is currently being drawn on.
  bool _isDrawing = false;

  /// A list of all the strokes that are drawn on the canvas.
  final List<Stroke> _strokes = [];

  // State Getters
  Size get canvasSize => _canvasSize;
  double get brushSize => _brushSize;
  Color get brushColor => _brushColor;
  bool get isDrawing => _isDrawing;
  List<Stroke> get strokes => List.unmodifiable(_strokes);

  // State Setters
  void setCanvasSize(Size size) => _setCanvasSize(size);
  void setBrushSize(double size) => _setBrushSize(size);
  void setBrushColor(Color color) => _setBrushColor(color);
  void startStroke(Offset point) => _startStroke(point);
  void addPoint(Offset point) => _addPoint(point);
  void endStroke() => _endStroke();
  void clearCanvas() => _clearCanvas();

  /// Sets the size of the canvas.
  void _setCanvasSize(Size size) {
    if (size == _canvasSize) return;
    _canvasSize = size;
    notifyListeners();
  }

  /// Sets the size of the brush being used to draw on the canvas.
  void _setBrushSize(double size) {
    if (size == _brushSize) return;
    _brushSize = size;
    notifyListeners();
  }

  /// Sets the colour of the brush being used to draw on the canvas.
  void _setBrushColor(Color color) {
    if (color == _brushColor) return;
    _brushColor = color;
    notifyListeners();
  }

  /// Converts a local point to a normalised coordinate
  Offset _normalisePoint(Offset localPoint) {
    if (_canvasSize.width <= 0 || _canvasSize.height <= 0) return localPoint;

    return Offset(localPoint.dx / _canvasSize.width, localPoint.dy / _canvasSize.height);
  }

  /// Starts a stroke by setting its first point and adding the stroke to the list of strokes.
  void _startStroke(Offset point) {
    _isDrawing = true;

    final Offset normalisedPoint = _normalisePoint(point);
    final Paint paint = Paint()
      ..color = _brushColor
      ..strokeWidth = _brushSize
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    _strokes.add(Stroke(points: [Offset(normalisedPoint.dx, normalisedPoint.dy)], paint: paint));
    notifyListeners();
  }

  /// Updates a stroke by adding a point to it and setting it as its latest point.
  void _addPoint(Offset point) {
    if (_strokes.isEmpty || !_isDrawing) return;

    final normalisedPoint = _normalisePoint(point);
    _strokes.last.addPoint(Offset(normalisedPoint.dx, normalisedPoint.dy));
    notifyListeners();
  }

  /// Ends a stroke by setting the value of isDrawing to false.
  void _endStroke() {
    _isDrawing = false;
    notifyListeners();
  }

  /// Removes all drawn strokes, and thus clears the canvas.
  void _clearCanvas() {
    _isDrawing = false;
    _strokes.clear();
    notifyListeners();
  }
}
