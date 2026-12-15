// Zavdannia 1, punkt 6 - stvorennia tochky z CartesianCoordinates i PolarCoordinates

import 'point.dart';

class CartesianCoordinates {
  double x;
  double y;

  CartesianCoordinates(this.x, this.y);
}

class PolarCoordinates {
  double radius;
  double angle;

  PolarCoordinates(this.radius, this.angle);
}

// v rozshyrenni ne mozhna zrobyty konstruktor, tomu metody
extension PointCoordinates on Point {
  static Point fromCartesian(CartesianCoordinates c) {
    return Point.cartesian(c.x, c.y);
  }

  static Point fromPolar(PolarCoordinates c) {
    return Point.polar(c.radius, c.angle);
  }
}
