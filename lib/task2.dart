// Zavdannia 2 - perevirka fihury

import 'point.dart';
import 'figure.dart';
import 'figure_measure.dart';

void printFigure(Figure f) {
  print('Typ: ${f.type.name}, tochok: ${f.count}, '
      'ploshcha: ${f.area.toStringAsFixed(2)}, '
      'perymetr: ${f.perimeter.toStringAsFixed(2)}');
}

void task2() {
  print('\n--- Zavdannia 2 ---');

  Figure line = Figure.fromPoints(Point.cartesian(0, 0), Point.cartesian(3, 4));
  printFigure(line);

  Figure triangle = Figure.fromPoints(
    Point.cartesian(0, 0),
    Point.cartesian(4, 0),
    Point.cartesian(0, 3),
  );
  printFigure(triangle);

  Figure square = Figure([
    Point.cartesian(0, 0),
    Point.cartesian(2, 0),
    Point.cartesian(2, 2),
    Point.cartesian(0, 2),
  ]);
  printFigure(square);
  print('square[2] = ${square[2].toText()}');

  print('Ploshcha kvadrata cherez funktsiiu typu: ${FigureMeasure.calcArea(square)}');
}
