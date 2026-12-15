// Zavdannia 2, punkty 1-4 - fihura

import 'point.dart';

enum FigureType { unknown, point, line, triangle, quadrilateral, polygon }

class Figure {
  // pryvatnyi spysok tochok, zzovni ne zminyty
  final List<Point> _points = [];
  FigureType type = FigureType.unknown;

  // stvorennia z masyvu tochok
  Figure(List<Point> points) {
    _points.addAll(points);
    type = findType(_points.length);
  }

  // stvorennia z riadu tochok (do 5 shtuk)
  Figure.fromPoints(Point p1, [Point? p2, Point? p3, Point? p4, Point? p5]) {
    _points.add(p1);
    if (p2 != null) _points.add(p2);
    if (p3 != null) _points.add(p3);
    if (p4 != null) _points.add(p4);
    if (p5 != null) _points.add(p5);
    type = findType(_points.length);
  }

  int get count => _points.length;

  // indeksator, napryklad figure[0]
  Point operator [](int index) {
    return _points[index];
  }

  // typ fihury za kilkistiu tochok
  static FigureType findType(int n) {
    if (n == 0) {
      return FigureType.unknown;
    } else if (n == 1) {
      return FigureType.point;
    } else if (n == 2) {
      return FigureType.line;
    } else if (n == 3) {
      return FigureType.triangle;
    } else if (n == 4) {
      return FigureType.quadrilateral;
    } else {
      return FigureType.polygon;
    }
  }
}
