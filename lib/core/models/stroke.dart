import 'package:flutter/material.dart';

class Stroke {
  Stroke({required this.paint, required this.points});

  final Paint paint;
  final List<Offset> points;

  void addPoint(Offset point) => points.add(point);
}
