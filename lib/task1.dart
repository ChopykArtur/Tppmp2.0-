// Zavdannia 1 - perevirka tochky

import 'dart:math';
import 'point.dart';
import 'point_distance.dart';
import 'point_coordinates.dart';
import 'point_factory.dart';

void task1() {
  print('--- Zavdannia 1 ---');

  Point p0 = Point();
  print('Tochka za zamovchuvanniam: ${p0.toText()}');

  Point a = Point.cartesian(3, 4);
  print('Tochka a: ${a.toText()}');
  print('Tochka a v poliarnii: ${a.toText(system: 'polar')}');

  Point b = Point.polar(2, pi / 2);
  print('Tochka b z poliarnykh: ${b.toText()}');

  a.move(1, 1);
  print('a pislia move(1, 1): ${a.toText()}');
  b.movePolar(5, 0);
  print('b pislia movePolar(5, 0): ${b.toText()}');

  print('Vidstan mizh a i b: ${PointDistance.distance(a, b).toStringAsFixed(2)}');

  Point c = PointCoordinates.fromCartesian(CartesianCoordinates(2, 3));
  print('Tochka z CartesianCoordinates: ${c.toText()}');
  Point d = PointCoordinates.fromPolar(PolarCoordinates(1, pi));
  print('Tochka z PolarCoordinates: ${d.toText()}');

  print('createCartesian: ${PointFactory.createCartesian(4, 4).toText()}');
  print('createPolar: ${PointFactory.createPolar(4, pi / 2).toText()}');
  print('createFromCartesian: ${PointFactory.createFromCartesian(CartesianCoordinates(0, 5)).toText()}');
  print('createFromPolar: ${PointFactory.createFromPolar(PolarCoordinates(5, 0)).toText()}');
}
