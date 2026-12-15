// Zavdannia 2, punkty 5-6 - ploshcha i perymetr

import 'figure.dart';
import 'point_distance.dart';

extension FigureMeasure on Figure {
  // ploshcha za formuloiu Haussa
  static double calcArea(Figure f) {
    if (f.count < 3) {
      return 0;
    }

    double sum = 0;
    for (int i = 0; i < f.count; i++) {
      int next = (i + 1) % f.count;
      sum += f[i].cartesian.x * f[next].cartesian.y;
      sum -= f[next].cartesian.x * f[i].cartesian.y;
    }
    return sum.abs() / 2;
  }

  // perymetr - suma vsikh storin
  static double calcPerimeter(Figure f) {
    if (f.count < 2) {
      return 0;
    }
    if (f.count == 2) {
      return PointDistance.distance(f[0], f[1]);
    }

    double sum = 0;
    for (int i = 0; i < f.count; i++) {
      int next = (i + 1) % f.count;
      sum += PointDistance.distance(f[i], f[next]);
    }
    return sum;
  }

  double get area => calcArea(this);
  double get perimeter => calcPerimeter(this);
}
