// Zavdannia 1, punkt 5 - vidstan mizh dvoma tochkamy

import 'dart:math';
import 'point.dart';

extension PointDistance on Point {
  static double distance(Point a, Point b) {
    double dx = a.cartesian.x - b.cartesian.x;
    double dy = a.cartesian.y - b.cartesian.y;
    return sqrt(dx * dx + dy * dy);
  }
}
