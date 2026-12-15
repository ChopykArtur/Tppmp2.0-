// Zavdannia 6 - tochka i kola
// klasy ne mozhna, tomu kolo tse spysok [x, y, radius], a tochka [x, y]

List<double>? biggestCircle(List<List<double>> circles, List<double> point) {
  List<double>? result;

  for (List<double> circle in circles) {
    double dx = point[0] - circle[0];
    double dy = point[1] - circle[1];
    double r = circle[2];

    // tochka v koli iakshcho dx^2 + dy^2 <= r^2
    if (dx * dx + dy * dy <= r * r) {
      if (result == null || r > result[2]) {
        result = circle;
      }
    }
  }

  return result;
}

void printResult(List<List<double>> circles, List<double> point) {
  List<double>? circle = biggestCircle(circles, point);
  if (circle == null) {
    print('Tochka $point ne vkhodyt v zhodne kolo');
  } else {
    print('Tochka $point -> naibilshe kolo: $circle');
  }
}

void task6() {
  print('\n--- Zavdannia 6 ---');

  List<List<double>> circles = [
    [0, 0, 2],
    [1, 1, 5],
    [10, 10, 3],
  ];
  print('Kola [x, y, r]: $circles');

  printResult(circles, [1, 1]);
  printResult(circles, [50, 50]);
}
