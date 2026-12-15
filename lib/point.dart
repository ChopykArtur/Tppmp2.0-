// Zavdannia 1, punkty 1-4 - tochka
// v dart nemaie struct, tomu vykorystovuiu class

import 'dart:math';

class CartesianPoint {
  final double x;
  final double y;

  CartesianPoint({this.x = 0, this.y = 0});
}

class PolarPoint {
  final double radius;
  final double angle; // kut v radianakh

  PolarPoint({this.radius = 0, this.angle = 0});
}

class Point {
  // _ oznachaie shcho pole pryvatne i zzovni ioho ne zminyty
  CartesianPoint _cartesian = CartesianPoint();
  PolarPoint _polar = PolarPoint();

  CartesianPoint get cartesian => _cartesian;
  PolarPoint get polar => _polar;

  // tochka (0; 0)
  Point();

  // stvorennia cherez dekartovi koordynaty
  Point.cartesian(double x, double y) {
    move(x, y);
  }

  // stvorennia cherez poliarni koordynaty
  Point.polar(double radius, double angle) {
    movePolar(radius, angle);
  }

  // zmistyty tochku (dekartovi), poliarni rakhuiutsia sami
  void move(double x, double y) {
    _cartesian = CartesianPoint(x: x, y: y);
    _polar = PolarPoint(radius: sqrt(x * x + y * y), angle: atan2(y, x));
  }

  // zmistyty tochku (poliarni), dekartovi rakhuiutsia sami
  void movePolar(double radius, double angle) {
    _polar = PolarPoint(radius: radius, angle: angle);
    _cartesian = CartesianPoint(x: radius * cos(angle), y: radius * sin(angle));
  }

  // vyvid tochky, za zamovchuvanniam v dekartovii systemi
  String toText({String system = 'cartesian'}) {
    if (system == 'polar') {
      return '(r = ${_polar.radius.toStringAsFixed(2)}, '
          'kut = ${_polar.angle.toStringAsFixed(2)})';
    }
    return '(${_cartesian.x.toStringAsFixed(2)}; ${_cartesian.y.toStringAsFixed(2)})';
  }
}
