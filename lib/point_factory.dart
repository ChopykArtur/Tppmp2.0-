// Zavdannia 1, punkt 7 - chotyry funktsii iaki stvoriuiut tochku

import 'point.dart';
import 'point_coordinates.dart';

extension PointFactory on Point {
  static Point createCartesian(double x, double y) {
    return Point.cartesian(x, y);
  }

  static Point createPolar(double radius, double angle) {
    return Point.polar(radius, angle);
  }

  static Point createFromCartesian(CartesianCoordinates c) {
    return Point.cartesian(c.x, c.y);
  }

  static Point createFromPolar(PolarCoordinates c) {
    return Point.polar(c.radius, c.angle);
  }
}
